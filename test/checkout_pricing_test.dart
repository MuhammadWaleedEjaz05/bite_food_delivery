import 'dart:convert';
import 'dart:typed_data';
import 'package:bite_food_delivery/features/checkout/data/models/checkout_quote_model.dart';
import 'package:bite_food_delivery/features/checkout/data/services/checkout_pricing.dart';
import 'package:bite_food_delivery/features/checkout/domain/repository/checkout_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class _RecordingAdapter implements HttpClientAdapter {
  RequestOptions? lastOptions;
  String? lastBody;
  int statusCode = 200;
  Map<String, dynamic> response = {};

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastOptions = options;
    if (requestStream != null) {
      final bytes = await requestStream.expand((chunk) => chunk).toList();
      lastBody = utf8.decode(bytes);
    } else {
      lastBody = options.data?.toString();
    }
    return ResponseBody.fromString(
      jsonEncode(response),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  final sampleFood = <String, dynamic>{
    'id': 'dish-1',
    'name': 'Zinger Burger',
    'RestuarantId': 'rest-1',
    'price': 525.5,
    'isAvailable': true,
    'sizes': ['Regular', 'Large'],
    'flavors': {'Spicy': 'Hot', 'Mild': 'Classic'},
  };

  final sampleRestaurant = <String, dynamic>{
    'id': 'rest-1',
    'isOpen': true,
    'deliveryFee': 100,
  };

  final sampleAddress = <String, dynamic>{
    'addressID': 'addr-1',
    'label': 'Home',
    'street': '12 Main St',
    'city': 'Lahore',
    'zipCode': '54000',
    'country': 'Pakistan',
  };

  group('checkout_pricing', () {
    test('minorUnits parses integers and decimals up to 2 places', () {
      expect(minorUnits(0), 0);
      expect(minorUnits(100), 10000);
      expect(minorUnits(100.0), 10000);
      expect(minorUnits(525.5), 52550);
      expect(minorUnits(12.34), 1234);
      expect(() => minorUnits(-1), throwsA(isA<CheckoutFailure>()));
      expect(() => minorUnits(12.345), throwsA(isA<CheckoutFailure>()));
      expect(() => minorUnits('100'), throwsA(isA<CheckoutFailure>()));
      expect(() => minorUnits(double.nan), throwsA(isA<CheckoutFailure>()));
    });

    test(
      'priceCart computes exact minor-unit totals and stable fingerprint',
      () {
        final line = <String, dynamic>{
          'lineID': 'line-1',
          'productID': 'dish-1',
          'quantity': 2,
          'selectedSize': 'Large',
          'selectedFlavors': ['Spicy', 'Mild', 'Spicy'],
        };
        final first = priceCart(
          lines: [line],
          foods: {'dish-1': sampleFood},
          restaurant: sampleRestaurant,
          address: sampleAddress,
          platformFeeMinor: 2000,
        );
        final second = priceCart(
          lines: [
            {
              'lineID': 'line-1',
              'productID': 'dish-1',
              'quantity': 2,
              'selectedSize': 'Large',
              'selectedFlavor': 'Mild, Spicy',
            },
          ],
          foods: {'dish-1': sampleFood},
          restaurant: sampleRestaurant,
          address: sampleAddress,
          platformFeeMinor: 2000,
        );

        expect(first.currency, 'PKR');
        expect(first.subtotalMinor, 105100);
        expect(first.deliveryMinor, 10000);
        expect(first.platformFeeMinor, 2000);
        expect(first.totalMinor, 117100);
        expect(first.items.single['selectedFlavors'], ['Mild', 'Spicy']);
        expect(first.items.single['selectedFlavor'], 'Mild, Spicy');
        expect(first.fingerprint, second.fingerprint);
      },
    );

    test(
      'priceCart rejects closed restaurant, mixed restaurants, and bad options',
      () {
        final validLine = <String, dynamic>{
          'lineID': 'line-1',
          'productID': 'dish-1',
          'quantity': 1,
          'selectedSize': 'Large',
          'selectedFlavors': ['Spicy'],
        };
        expect(
          () => priceCart(
            lines: [validLine],
            foods: {'dish-1': sampleFood},
            restaurant: {...sampleRestaurant, 'isOpen': false},
            address: sampleAddress,
          ),
          throwsA(isA<CheckoutFailure>().having((e) => e.stale, 'stale', true)),
        );
        expect(
          () => priceCart(
            lines: [
              validLine,
              {...validLine, 'lineID': 'line-2', 'productID': 'dish-2'},
            ],
            foods: {
              'dish-1': sampleFood,
              'dish-2': {
                ...sampleFood,
                'id': 'dish-2',
                'RestuarantId': 'rest-2',
              },
            },
            restaurant: sampleRestaurant,
            address: sampleAddress,
          ),
          throwsA(isA<CheckoutFailure>().having((e) => e.stale, 'stale', true)),
        );
        expect(
          () => priceCart(
            lines: [
              {...validLine, 'selectedSize': 'XL'},
            ],
            foods: {'dish-1': sampleFood},
            restaurant: sampleRestaurant,
            address: sampleAddress,
          ),
          throwsA(isA<CheckoutFailure>().having((e) => e.stale, 'stale', true)),
        );
        expect(
          () => priceCart(
            lines: [
              {
                ...validLine,
                'selectedFlavors': ['Unknown'],
              },
            ],
            foods: {'dish-1': sampleFood},
            restaurant: sampleRestaurant,
            address: sampleAddress,
          ),
          throwsA(isA<CheckoutFailure>().having((e) => e.stale, 'stale', true)),
        );
      },
    );

    test('id and request validators enforce safe Firestore identifiers', () {
      expect(isValidCheckoutId('uid_123'), true);
      expect(isValidCheckoutId('bad/id'), false);
      expect(isValidCheckoutId(''), false);
      expect(isValidRequestId('123e4567-e89b-12d3-a456-426614174000'), true);
      expect(isValidRequestId('not-a-uuid'), false);
    });

    test(
      'publicQuoteJson preserves fields and extends expiry when card is reserved',
      () {
        final quote = <String, dynamic>{
          'deliveryAddress': sampleAddress,
          'cardReserved': true,
          'currency': 'PKR',
          'subtotalMinor': 105100,
          'deliveryMinor': 10000,
          'platformFeeMinor': 2000,
          'totalMinor': 117100,
          'expiresAt': 1000,
        };
        final out = publicQuoteJson('uid_q1', quote, nowMs: 5000);
        expect(out['quoteId'], 'uid_q1');
        expect(out['cardPending'], true);
        expect(out['expiresAt'], 5000 + 5 * 60 * 1000);
      },
    );

    test(
      'Dio form-urlencoded encoding sends Stripe PaymentIntent fields',
      () async {
        final adapter = _RecordingAdapter()
          ..response = {'id': 'pi_test_1', 'status': 'requires_payment_method'};
        final dio = Dio()..httpClientAdapter = adapter;
        await dio.post<Map<String, dynamic>>(
          'https://api.stripe.com/v1/payment_intents',
          data: {
            'amount': '117100',
            'currency': 'pkr',
            'payment_method_types[]': 'card',
            'metadata[quoteId]': 'u1_q1',
            'metadata[userId]': 'u1',
          },
          options: Options(
            contentType: Headers.formUrlEncodedContentType,
            headers: {
              'Authorization': 'Bearer sk_test_dummy',
              'Idempotency-Key': 'bite-card-u1_q1',
            },
          ),
        );
        expect(
          adapter.lastOptions?.headers['Authorization'],
          'Bearer sk_test_dummy',
        );
        expect(
          adapter.lastOptions?.headers['Idempotency-Key'],
          'bite-card-u1_q1',
        );
        expect(adapter.lastBody, contains('amount=117100'));
        expect(adapter.lastBody, contains('currency=pkr'));
        expect(adapter.lastBody, contains('payment_method_types%5B%5D=card'));
        expect(adapter.lastBody, contains('metadata%5BquoteId%5D=u1_q1'));
        expect(adapter.lastBody, contains('metadata%5BuserId%5D=u1'));
      },
    );

    test('CheckoutQuoteModel.fromJson throws FormatException on invalid types', () {
      expect(
        () => CheckoutQuoteModel.fromJson({
          'quoteId': 'u1_q1',
          'currency': 'PKR',
          'subtotalMinor': 100.5,
          'deliveryMinor': 100,
          'platformFeeMinor': 20,
          'totalMinor': 220,
          'expiresAt': 1000,
        }),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
