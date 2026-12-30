import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/checkout_repository.dart';
import '../models/checkout_quote.dart';
import 'checkout_cart_reader.dart';
import 'checkout_pricing.dart';

class FirebaseCheckoutRepository implements CheckoutRepository {
  FirebaseCheckoutRepository(
    this.database, {
    required this.currentUserId,
    CheckoutCartReader? cartReader,
    DateTime Function()? now,
  }) : cartReader = cartReader ?? CheckoutCartReader(database),
       now = now ?? DateTime.now;

  final FirebaseFirestore database;
  final String? Function() currentUserId;
  final CheckoutCartReader cartReader;
  final DateTime Function() now;

  String _requireUser() {
    final uid = currentUserId();
    if (uid == null || uid.isEmpty) throw const CheckoutFailure();
    return uid;
  }

  @override
  Future<CheckoutQuote> quote({
    required String cartId,
    required String addressId,
    required String requestId,
  }) async {
    try {
      final uid = _requireUser();
      final validCartId = requireCheckoutId(cartId);
      final validAddressId = requireCheckoutId(addressId);
      if (!isValidRequestId(requestId)) throw const CheckoutFailure();

      final pendingCart = await database
          .collection('CartDB')
          .doc(validCartId)
          .get();
      final pendingData = pendingCart.data();
      final pendingQuoteId = pendingData?['checkoutQuoteId'];
      if (pendingData?['userID'] == uid && pendingQuoteId is String) {
        final pending = await database
            .collection('CheckoutQuotes')
            .doc(pendingQuoteId)
            .get();
        final data = pending.data();
        if (pending.exists &&
            data != null &&
            data['userId'] == uid &&
            data['cardReserved'] == true &&
            data['used'] != true) {
          return CheckoutQuote.fromJson(
            publicQuoteJson(
              pending.id,
              data,
              nowMs: now().millisecondsSinceEpoch,
            ),
          );
        }
        throw const CheckoutFailure(stale: true);
      }

      final refs = await cartReader.resolveRefs(
        uid: uid,
        cartId: validCartId,
        addressId: validAddressId,
      );
      final quoteId = '${uid}_$requestId';
      final quoteRef = database.collection('CheckoutQuotes').doc(quoteId);
      final nowMs = now().millisecondsSinceEpoch;

      final payload = await database.runTransaction((tx) async {
        final existing = await tx.get(quoteRef);
        final loaded = await cartReader.readInTransaction(
          tx,
          uid: uid,
          refs: refs,
        );
        if (existing.exists) {
          final q = existing.data()!;
          if (q['userId'] != uid ||
              q['cartId'] != validCartId ||
              q['addressId'] != validAddressId ||
              q['fingerprint'] != loaded.priced.fingerprint ||
              (q['expiresAt'] as int) <= nowMs ||
              q['used'] == true) {
            throw const CheckoutFailure(stale: true);
          }
          return publicQuoteJson(quoteId, q, nowMs: nowMs);
        }
        final q = <String, dynamic>{
          ...loaded.priced.toQuoteFields(),
          'userId': uid,
          'cartId': validCartId,
          'addressId': validAddressId,
          'expiresAt': nowMs + 5 * 60 * 1000,
          'used': false,
        };
        tx.set(quoteRef, q);
        return publicQuoteJson(quoteId, q, nowMs: nowMs);
      });
      return CheckoutQuote.fromJson(payload);
    } on CheckoutFailure {
      rethrow;
    } on FirebaseException {
      throw const CheckoutFailure();
    }
  }

  @override
  Future<String> placeCashOrder(String quoteId) async {
    try {
      final uid = _requireUser();
      final validQuoteId = requireCheckoutId(quoteId);
      final quoteRef = database.collection('CheckoutQuotes').doc(validQuoteId);
      final orderRef = database.collection('OrdersDB').doc(validQuoteId);

      // Check existing order or load quote metadata before running transaction.
      final existingOrder = await orderRef.get();
      if (existingOrder.exists) {
        if (existingOrder.data()?['userId'] != uid) {
          throw const CheckoutFailure();
        }
        return orderRef.id;
      }
      final quoteSnap = await quoteRef.get();
      final initialQuote = quoteSnap.data();
      if (!quoteSnap.exists ||
          initialQuote == null ||
          initialQuote['userId'] != uid) {
        throw const CheckoutFailure();
      }
      if (initialQuote['used'] == true ||
          initialQuote['cardReserved'] == true ||
          (initialQuote['expiresAt'] as int) <= now().millisecondsSinceEpoch) {
        throw const CheckoutFailure(stale: true);
      }
      final refs = await cartReader.resolveRefs(
        uid: uid,
        cartId: requireCheckoutId(initialQuote['cartId']),
        addressId: requireCheckoutId(initialQuote['addressId']),
      );

      final nowTime = now();
      return await database.runTransaction((tx) async {
        final quote = await tx.get(quoteRef);
        final existing = await tx.get(orderRef);
        final q = quote.data();
        if (!quote.exists || q == null || q['userId'] != uid) {
          throw const CheckoutFailure();
        }
        if (existing.exists) {
          if (existing.data()?['userId'] != uid) {
            throw const CheckoutFailure();
          }
          return orderRef.id;
        }
        if (q['used'] == true ||
            q['cardReserved'] == true ||
            (q['expiresAt'] as int) <= nowTime.millisecondsSinceEpoch) {
          throw const CheckoutFailure(stale: true);
        }
        final loaded = await cartReader.readInTransaction(
          tx,
          uid: uid,
          refs: refs,
        );
        if (loaded.priced.fingerprint != q['fingerprint']) {
          throw const CheckoutFailure(stale: true);
        }
        final priced = loaded.priced;
        tx.set(orderRef, {
          'orderId': orderRef.id,
          'userId': uid,
          'restaurantId': priced.restaurantId,
          'cartID': q['cartId'],
          'totalPrice': priced.totalMinor / 100,
          'totalMinor': priced.totalMinor,
          'currency': priced.currency,
          'deliveryAddressId': q['addressId'],
          'deliveryAddress': priced.deliveryAddress,
          'paymentMethod': 'onCash',
          'orderStatus': 'received',
          'isPaid': false,
          'orderPlacedAt': nowTime.toUtc().toIso8601String(),
          'orderDeliveredAt': null,
        });
        for (final item in priced.items) {
          tx.set(
            orderRef.collection('Items').doc(item['lineID'] as String),
            item,
          );
        }
        for (final ref in loaded.lineRefs) {
          tx.delete(ref);
        }
        tx.update(quoteRef, {'used': true, 'orderId': orderRef.id});
        return orderRef.id;
      });
    } on CheckoutFailure {
      rethrow;
    } on FirebaseException {
      throw const CheckoutFailure();
    }
  }
}
