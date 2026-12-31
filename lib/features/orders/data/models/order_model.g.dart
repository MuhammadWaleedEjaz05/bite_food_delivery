// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => _OrderModel(
  orderId: _readOrderId(json, 'orderId') as String,
  userId: json['userId'] as String? ?? '',
  restaurantId: json['restaurantId'] as String? ?? '',
  cartID: json['cartID'] as String? ?? '',
  totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
  deliveryAddressId: json['deliveryAddressId'] as String? ?? '',
  paymentMethod: json['paymentMethod'] == null
      ? CreditCardType.visa
      : _paymentMethodFromJson(json['paymentMethod']),
  orderPlacedAt: _placedAtFromJson(json['orderPlacedAt']),
  orderDeliveredAt: _deliveredAtFromJson(json['orderDeliveredAt']),
  orderStatus: json['orderStatus'] == null
      ? OrderStatus.received
      : _orderStatusFromJson(json['orderStatus']),
  isPaid: json['isPaid'] as bool? ?? false,
);

Map<String, dynamic> _$OrderModelToJson(_OrderModel instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'userId': instance.userId,
      'restaurantId': instance.restaurantId,
      'cartID': instance.cartID,
      'totalPrice': instance.totalPrice,
      'deliveryAddressId': instance.deliveryAddressId,
      'paymentMethod': _paymentMethodToJson(instance.paymentMethod),
      'orderPlacedAt': instance.orderPlacedAt.toIso8601String(),
      'orderDeliveredAt': instance.orderDeliveredAt?.toIso8601String(),
      'orderStatus': _orderStatusToJson(instance.orderStatus),
      'isPaid': instance.isPaid,
    };
