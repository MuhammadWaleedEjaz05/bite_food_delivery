import 'dart:convert';
import '../../domain/repository/checkout_repository.dart';

const defaultPlatformFeeMinor = int.fromEnvironment(
  'PLATFORM_FEE_MINOR',
  defaultValue: 2000,
);

final _pricePattern = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$');
final _uuidPattern = RegExp(r'^[0-9a-f-]{36}$', caseSensitive: false);
const _maxWholeUnits = 9999999999;
const _maxTotalMinor = 99999999;

bool isValidCheckoutId(Object? value) =>
    value is String &&
    value.isNotEmpty &&
    value.length <= 200 &&
    !value.contains('/');

bool isValidRequestId(Object? value) =>
    isValidCheckoutId(value) && _uuidPattern.hasMatch(value as String);

String requireCheckoutId(Object? value) {
  if (!isValidCheckoutId(value)) throw const CheckoutFailure(stale: true);
  return value as String;
}

int minorUnits(Object? value) {
  if (value is! num || !value.isFinite || value < 0) {
    throw const CheckoutFailure(stale: true);
  }
  final match = _pricePattern.firstMatch(value.toString());
  if (match == null) throw const CheckoutFailure(stale: true);
  final whole = int.tryParse(match.group(1)!);
  final fraction = int.tryParse((match.group(2) ?? '').padRight(2, '0'));
  if (whole == null || fraction == null || whole > _maxWholeUnits) {
    throw const CheckoutFailure(stale: true);
  }
  return whole * 100 + fraction;
}

List<String> normalizeFlavors(Map<String, dynamic> line) {
  final rawList = line['selectedFlavors'];
  final List<String> values;
  if (rawList != null) {
    if (rawList is! List) throw const CheckoutFailure(stale: true);
    values = <String>[];
    for (final entry in rawList) {
      if (entry is! String) throw const CheckoutFailure(stale: true);
      values.add(entry);
    }
  } else {
    final rawString = line['selectedFlavor'];
    values = rawString is String && rawString.isNotEmpty
        ? rawString.split(', ')
        : const <String>[];
  }
  return values.toSet().toList()..sort();
}

class PricedCart {
  const PricedCart({
    required this.currency,
    required this.items,
    required this.restaurantId,
    required this.deliveryAddress,
    required this.subtotalMinor,
    required this.deliveryMinor,
    required this.platformFeeMinor,
    required this.totalMinor,
    required this.fingerprint,
  });

  final String currency;
  final List<Map<String, dynamic>> items;
  final String restaurantId;
  final Map<String, dynamic> deliveryAddress;
  final int subtotalMinor;
  final int deliveryMinor;
  final int platformFeeMinor;
  final int totalMinor;
  final String fingerprint;

  Map<String, dynamic> toQuoteFields() => {
    'currency': currency,
    'items': items,
    'restaurantId': restaurantId,
    'deliveryAddress': deliveryAddress,
    'subtotalMinor': subtotalMinor,
    'deliveryMinor': deliveryMinor,
    'platformFeeMinor': platformFeeMinor,
    'totalMinor': totalMinor,
    'fingerprint': fingerprint,
  };
}

PricedCart priceCart({
  required List<Map<String, dynamic>> lines,
  required Map<String, Map<String, dynamic>> foods,
  required Map<String, dynamic> restaurant,
  required Map<String, dynamic> address,
  int platformFeeMinor = defaultPlatformFeeMinor,
}) {
  if (lines.isEmpty || lines.length > 100) {
    throw const CheckoutFailure(stale: true);
  }
  if (restaurant['isOpen'] != true) {
    throw const CheckoutFailure(stale: true);
  }
  for (final key in const ['street', 'city', 'country']) {
    final value = address[key];
    if (value is! String || value.trim().isEmpty) {
      throw const CheckoutFailure(stale: true);
    }
  }
  if (platformFeeMinor < 0) {
    throw const CheckoutFailure(stale: true);
  }

  final items = <Map<String, dynamic>>[];
  for (final line in lines) {
    final productId = line['productID'];
    final lineId = line['lineID'];
    final food = productId is String ? foods[productId] : null;
    if (lineId is! String ||
        productId is! String ||
        food == null ||
        food['isAvailable'] == false ||
        food['RestuarantId'] != restaurant['id']) {
      throw const CheckoutFailure(stale: true);
    }
    final quantity = line['quantity'];
    if (quantity is! int || quantity < 1 || quantity > 99) {
      throw const CheckoutFailure(stale: true);
    }
    final size = (line['selectedSize'] as String?) ?? '';
    final rawSizes = food['sizes'];
    final sizes = rawSizes is List ? rawSizes : const [];
    if (sizes.isEmpty ? size.isNotEmpty : !sizes.contains(size)) {
      throw const CheckoutFailure(stale: true);
    }
    final rawFlavors = food['flavors'];
    final allowedFlavors = rawFlavors is Map ? rawFlavors : const {};
    final flavors = normalizeFlavors(line);
    if (!flavors.every(allowedFlavors.containsKey)) {
      throw const CheckoutFailure(stale: true);
    }
    final unitMinor = minorUnits(food['price']);
    items.add({
      'lineID': lineId,
      'productID': productId,
      'quantity': quantity,
      'selectedSize': size,
      'selectedFlavors': flavors,
      'selectedFlavor': flavors.join(', '),
      'product': food,
      'unitMinor': unitMinor,
      'totalMinor': unitMinor * quantity,
    });
  }
  items.sort(
    (a, b) => (a['lineID'] as String).compareTo(b['lineID'] as String),
  );

  final subtotalMinor = items.fold<int>(
    0,
    (sum, item) => sum + (item['totalMinor'] as int),
  );
  final deliveryMinor = minorUnits(restaurant['deliveryFee']);
  final totalMinor = subtotalMinor + deliveryMinor + platformFeeMinor;
  if (totalMinor <= 0 || totalMinor > _maxTotalMinor) {
    throw const CheckoutFailure(stale: true);
  }

  final deliveryAddress = <String, dynamic>{
    for (final key in const [
      'addressID',
      'label',
      'street',
      'city',
      'zipCode',
      'country',
    ])
      key: address[key] ?? '',
  };

  final fingerprint = jsonEncode({
    'items': [
      for (final item in items)
        {
          'lineID': item['lineID'],
          'productID': item['productID'],
          'quantity': item['quantity'],
          'selectedSize': item['selectedSize'],
          'selectedFlavors': item['selectedFlavors'],
          'selectedFlavor': item['selectedFlavor'],
          'unitMinor': item['unitMinor'],
          'totalMinor': item['totalMinor'],
          'restaurantId':
              (item['product'] as Map<String, dynamic>)['RestuarantId'],
        },
    ],
    'deliveryAddress': deliveryAddress,
    'deliveryMinor': deliveryMinor,
    'platformFeeMinor': platformFeeMinor,
  });

  return PricedCart(
    currency: 'PKR',
    items: items,
    restaurantId: restaurant['id'] as String,
    deliveryAddress: deliveryAddress,
    subtotalMinor: subtotalMinor,
    deliveryMinor: deliveryMinor,
    platformFeeMinor: platformFeeMinor,
    totalMinor: totalMinor,
    fingerprint: fingerprint,
  );
}

Map<String, dynamic> publicQuoteJson(
  String quoteId,
  Map<String, dynamic> quote, {
  int? nowMs,
}) => {
  'quoteId': quoteId,
  'deliveryAddress': quote['deliveryAddress'],
  'cardPending': quote['cardReserved'] == true,
  'currency': quote['currency'],
  'subtotalMinor': quote['subtotalMinor'],
  'deliveryMinor': quote['deliveryMinor'],
  'platformFeeMinor': quote['platformFeeMinor'],
  'totalMinor': quote['totalMinor'],
  'expiresAt': quote['cardReserved'] == true
      ? (nowMs ?? DateTime.now().millisecondsSinceEpoch) + 5 * 60 * 1000
      : quote['expiresAt'],
};
