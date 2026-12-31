import 'dart:convert';

import 'package:bite_food_delivery/app/constants/fa_keys.dart';
import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/checkout/data/datasources/checkout_cart_reader.dart';
import 'package:bite_food_delivery/features/checkout/data/services/checkout_pricing.dart';
import 'package:bite_food_delivery/features/checkout/domain/repository/card_payment_gateway.dart';
import 'package:bite_food_delivery/features/checkout/domain/repository/checkout_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

typedef PaymentSheetPresenter = Future<void> Function(String clientSecret);

/// Serverless client-side Stripe gateway that creates/retrieves/cancels
/// PaymentIntents directly against Stripe's REST API and settles orders in
/// Firestore. Requires `STRIPE_PUBLISHABLE_KEY` and `STRIPE_SECRET_KEY` via
/// `--dart-define` (use test keys only in client builds).
class StripeCardPaymentGatewayImpl implements CardPaymentGateway {
  StripeCardPaymentGatewayImpl({
    required this.database,
    required this.dio,
    required this.currentUserId,
    CheckoutCartReader? cartReader,
    this.publishableKey = FaKeys.stripePublishableKey,
    this.secretKey = FaKeys.stripeSecretKey,
    DateTime Function()? now,
    PaymentSheetPresenter? presentSheet,
  }) : cartReader = cartReader ?? CheckoutCartReader(database),
       now = now ?? DateTime.now,
       _presentSheet = presentSheet ?? _defaultPresentSheet;

  final FirebaseFirestore database;
  final Dio dio;
  final String? Function() currentUserId;
  final CheckoutCartReader cartReader;
  final String publishableKey;
  final String secretKey;
  final DateTime Function() now;
  final PaymentSheetPresenter _presentSheet;

  static const _stripeBaseUrl = 'https://api.stripe.com/v1/payment_intents';
  static const _maxIdempotencyAgeMs = 23 * 60 * 60 * 1000;

  static Future<void> _defaultPresentSheet(String clientSecret) async {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: 'Bite',
      ),
    );
    await Stripe.instance.presentPaymentSheet();
  }

  @override
  bool get available =>
      publishableKey.isNotEmpty &&
      secretKey.isNotEmpty &&
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  String _requireUser() {
    final uid = currentUserId();
    if (uid == null || uid.isEmpty) throw const CheckoutFailure();
    return uid;
  }

  DocumentReference<Map<String, dynamic>> _quoteRef(String quoteId) =>
      database.collection('CheckoutQuotes').doc(quoteId);

  Map<String, String> _headers([String? idempotencyKey]) => {
    'Authorization': 'Bearer $secretKey',
    'Idempotency-Key': ?idempotencyKey,
  };

  Future<Map<String, dynamic>> _ownedQuote(String uid, String quoteId) async {
    final doc = await _quoteRef(quoteId).get();
    final data = doc.data();
    if (!doc.exists || data == null || data['userId'] != uid) {
      throw const CheckoutFailure();
    }
    return data;
  }

  Future<Map<String, dynamic>> _createIntent(
    String uid,
    String quoteId,
    Map<String, dynamic> quote,
  ) async {
    try {
      final response = await dio.post<Map<String, dynamic>>(
        _stripeBaseUrl,
        data: {
          'amount': '${quote['totalMinor']}',
          'currency': '${quote['currency']}'.toLowerCase(),
          'payment_method_types[]': 'card',
          'metadata[quoteId]': quoteId,
          'metadata[userId]': uid,
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: _headers('bite-card-$quoteId'),
        ),
      );
      final data = response.data;
      if (data == null || data['id'] is! String) throw const CheckoutFailure();
      return data;
    } on DioException {
      throw const CheckoutFailure();
    }
  }

  Future<Map<String, dynamic>> _retrieveIntent(String intentId) async {
    try {
      final response = await dio.get<Map<String, dynamic>>(
        '$_stripeBaseUrl/$intentId',
        options: Options(headers: _headers()),
      );
      final data = response.data;
      if (data == null || data['id'] is! String) throw const CheckoutFailure();
      return data;
    } on DioException {
      throw const CheckoutFailure();
    }
  }

  Future<Map<String, dynamic>> _cancelIntent(String intentId) async {
    try {
      final response = await dio.post<Map<String, dynamic>>(
        '$_stripeBaseUrl/$intentId/cancel',
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: _headers(),
        ),
      );
      final data = response.data;
      if (data == null || data['id'] is! String) throw const CheckoutFailure();
      return data;
    } on DioException {
      throw const CheckoutFailure();
    }
  }

  Future<void> _reserve(String uid, String quoteId) async {
    final initial = await _ownedQuote(uid, quoteId);
    if (initial['cardReserved'] == true) return;
    final nowMs = now().millisecondsSinceEpoch;
    if (initial['used'] == true || (initial['expiresAt'] as int) <= nowMs) {
      throw const CheckoutFailure(stale: true);
    }
    final refs = await cartReader.resolveRefs(
      uid: uid,
      cartId: requireCheckoutId(initial['cartId']),
      addressId: requireCheckoutId(initial['addressId']),
    );
    await database.runTransaction((tx) async {
      final ref = _quoteRef(quoteId);
      final doc = await tx.get(ref);
      final q = doc.data();
      if (!doc.exists || q == null || q['userId'] != uid) {
        throw const CheckoutFailure();
      }
      if (q['cardReserved'] == true) return;
      if (q['used'] == true ||
          (q['expiresAt'] as int) <= now().millisecondsSinceEpoch) {
        throw const CheckoutFailure(stale: true);
      }
      final loaded = await cartReader.readInTransaction(
        tx,
        uid: uid,
        refs: refs,
      );
      if (q['fingerprint'] != loaded.priced.fingerprint) {
        throw const CheckoutFailure(stale: true);
      }
      tx.update(ref, {'cardReserved': true, 'cardStartedAt': nowMs});
      tx.update(refs.cartRef, {'checkoutQuoteId': quoteId});
    });
  }

  Future<Map<String, dynamic>> _ensureIntent(String uid, String quoteId) async {
    final q = await _ownedQuote(uid, quoteId);
    if (q['cardReserved'] != true) throw const CheckoutFailure(stale: true);
    final existingIntentId = q['intentId'];
    if (existingIntentId is String && existingIntentId.isNotEmpty) {
      return _retrieveIntent(existingIntentId);
    }
    final startedAt = q['cardStartedAt'];
    if (startedAt is! int ||
        now().millisecondsSinceEpoch - startedAt > _maxIdempotencyAgeMs) {
      throw const CheckoutFailure();
    }
    final pi = await _createIntent(uid, quoteId, q);
    final intentId = pi['id'] as String;
    await database.runTransaction((tx) async {
      final ref = _quoteRef(quoteId);
      final current = await tx.get(ref);
      final savedId = current.data()?['intentId'];
      if (savedId is String && savedId.isNotEmpty && savedId != intentId) {
        throw const CheckoutFailure();
      }
      tx.update(ref, {'intentId': intentId});
    });
    return pi;
  }

  Future<Map<String, dynamic>> _settle(Map<String, dynamic> pi) async {
    final metadata = pi['metadata'];
    final quoteId = metadata is Map ? metadata['quoteId'] : null;
    if (!isValidCheckoutId(quoteId)) throw const CheckoutFailure();
    final id = quoteId as String;
    final quoteRef = _quoteRef(id);
    final initialSnap = await quoteRef.get();
    final initial = initialSnap.data();
    if (!initialSnap.exists || initial == null) throw const CheckoutFailure();
    final cartRef = database
        .collection('CartDB')
        .doc(requireCheckoutId(initial['cartId']));
    final linesQuery = await cartRef.collection('Products').get();
    final lineRefs = [for (final doc in linesQuery.docs) doc.reference];
    final orderRef = database.collection('OrdersDB').doc(id);

    return database.runTransaction((tx) async {
      final quoteDoc = await tx.get(quoteRef);
      final orderDoc = await tx.get(orderRef);
      final cartDoc = await tx.get(cartRef);
      final lineSnaps = <DocumentSnapshot<Map<String, dynamic>>>[];
      for (final lineRef in lineRefs) {
        lineSnaps.add(await tx.get(lineRef));
      }

      final q = quoteDoc.data();
      if (!quoteDoc.exists || q == null) throw const CheckoutFailure();
      final metaUserId = metadata is Map ? metadata['userId'] : null;
      final savedIntentId = q['intentId'];
      final currency = '${q['currency']}'.toLowerCase();
      if (q['cardReserved'] != true ||
          metaUserId != q['userId'] ||
          (savedIntentId is String &&
              savedIntentId.isNotEmpty &&
              savedIntentId != pi['id']) ||
          pi['amount'] != q['totalMinor'] ||
          pi['currency'] != currency) {
        throw const CheckoutFailure();
      }
      if (orderDoc.exists) return {'orderId': id, 'status': 'succeeded'};

      final status = pi['status'];
      final cartData = cartDoc.data();
      if (status == 'canceled') {
        tx.update(quoteRef, {
          'used': true,
          'intentId': pi['id'],
          'paymentStatus': 'canceled',
        });
        if (cartData?['checkoutQuoteId'] == id) {
          tx.update(cartRef, {'checkoutQuoteId': null});
        }
        return {'status': 'canceled'};
      }
      if (status != 'succeeded') return {'status': status};
      if (pi['amount_received'] != q['totalMinor'] ||
          q['paymentStatus'] == 'canceled') {
        throw const CheckoutFailure();
      }

      final totalMinor = q['totalMinor'] as int;
      final items = (q['items'] as List)
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList();
      tx.set(orderRef, {
        'orderId': id,
        'userId': q['userId'],
        'restaurantId': q['restaurantId'],
        'cartID': q['cartId'],
        'totalPrice': totalMinor / 100,
        'totalMinor': totalMinor,
        'currency': q['currency'],
        'deliveryAddressId': q['addressId'],
        'deliveryAddress': q['deliveryAddress'],
        'paymentMethod': 'card',
        'paymentProvider': 'stripe',
        'paymentIntentId': pi['id'],
        'orderStatus': 'received',
        'isPaid': true,
        'orderPlacedAt': now().toUtc().toIso8601String(),
        'orderDeliveredAt': null,
      });
      for (final item in items) {
        tx.set(
          orderRef.collection('Items').doc(item['lineID'] as String),
          item,
        );
      }
      for (final line in lineSnaps) {
        final data = line.data();
        if (!line.exists || data == null) continue;
        final match = items
            .where((item) => item['lineID'] == line.id)
            .firstOrNull;
        if (match == null) continue;
        final sameFlavors = _safeSameFlavors(data, match['selectedFlavors']);
        if (data['productID'] == match['productID'] &&
            data['quantity'] == match['quantity'] &&
            (data['selectedSize'] ?? '') == (match['selectedSize'] ?? '') &&
            sameFlavors) {
          tx.delete(line.reference);
        }
      }
      tx.update(quoteRef, {
        'used': true,
        'intentId': pi['id'],
        'orderId': id,
        'paymentStatus': 'succeeded',
      });
      if (cartData?['checkoutQuoteId'] == id) {
        tx.update(cartRef, {'checkoutQuoteId': null});
      }
      return {'orderId': id, 'status': 'succeeded'};
    });
  }

  bool _safeSameFlavors(Map<String, dynamic> line, Object? expected) {
    try {
      return jsonEncode(normalizeFlavors(line)) == jsonEncode(expected ?? []);
    } on CheckoutFailure {
      return false;
    }
  }

  String? _order(Map<String, dynamic> data) {
    final id = data['orderId'];
    if (data['status'] == 'succeeded' && id is String && id.isNotEmpty) {
      return id;
    }
    if (data['status'] == 'canceled') return null;
    throw const CheckoutFailure();
  }

  @override
  Future<Either<Failures, String?>> pay(String quoteId) async {
    if (!available) return const Left(PaymentFailure('payment_unavailable'));
    try {
      final uid = _requireUser();
      final validQuoteId = requireCheckoutId(quoteId);
      await _reserve(uid, validQuoteId);
      final pi = await _ensureIntent(uid, validQuoteId);
      final settled = await _settle(pi);
      if (settled['status'] == 'succeeded' || settled['status'] == 'canceled') {
        return Right(_order(settled));
      }
      if (settled['status'] == 'processing') throw const CheckoutFailure();
      final secret = pi['client_secret'];
      if (secret is! String || secret.isEmpty) throw const CheckoutFailure();
      try {
        await _presentSheet(secret);
      } on StripeException catch (e) {
        if (e.error.code == FailureCode.Canceled) {
          return await cancel(validQuoteId);
        }
        rethrow;
      }
      return Right(_order(await _settle(await _ensureIntent(uid, validQuoteId))));
    } on CheckoutFailure catch (e) {
      return Left(PaymentFailure('payment_failed', stale: e.stale));
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'payment_failed'));
    } catch (e) {
      return Left(PaymentFailure(e.toString()));
    }
  }

  Future<void> _releaseUncreatedReservation(String uid, String quoteId) async {
    final quoteRef = _quoteRef(quoteId);
    final initialSnap = await quoteRef.get();
    final initial = initialSnap.data();
    if (!initialSnap.exists || initial == null || initial['userId'] != uid) {
      throw const CheckoutFailure();
    }
    final cartRef = database
        .collection('CartDB')
        .doc(requireCheckoutId(initial['cartId']));
    await database.runTransaction((tx) async {
      final quoteDoc = await tx.get(quoteRef);
      final cartDoc = await tx.get(cartRef);
      final q = quoteDoc.data();
      if (!quoteDoc.exists || q == null || q['userId'] != uid) {
        throw const CheckoutFailure();
      }
      final existingIntent = q['intentId'];
      if (existingIntent is String && existingIntent.isNotEmpty) {
        throw const CheckoutFailure();
      }
      tx.update(quoteRef, {'used': true, 'paymentStatus': 'canceled'});
      if (cartDoc.data()?['checkoutQuoteId'] == quoteId) {
        tx.update(cartRef, {'checkoutQuoteId': null});
      }
    });
  }

  @override
  Future<Either<Failures, String?>> cancel(String quoteId) async {
    try {
      final uid = _requireUser();
      final validQuoteId = requireCheckoutId(quoteId);
      final quote = await _ownedQuote(uid, validQuoteId);
      final existingIntentId = quote['intentId'];
      final startedAt = quote['cardStartedAt'];
      if (quote['cardReserved'] == true &&
          (existingIntentId is! String || existingIntentId.isEmpty) &&
          startedAt is int &&
          now().millisecondsSinceEpoch - startedAt > _maxIdempotencyAgeMs) {
        await _releaseUncreatedReservation(uid, validQuoteId);
        return const Right(null);
      }
      var pi = await _ensureIntent(uid, validQuoteId);
      if (pi['status'] != 'succeeded' && pi['status'] != 'canceled') {
        try {
          pi = await _cancelIntent(pi['id'] as String);
        } on CheckoutFailure {
          pi = await _retrieveIntent(pi['id'] as String);
        }
      }
      return Right(_order(await _settle(pi)));
    } on CheckoutFailure catch (e) {
      return Left(PaymentFailure('payment_failed', stale: e.stale));
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'payment_failed'));
    } catch (e) {
      return Left(PaymentFailure(e.toString()));
    }
  }
}
