import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/payments/domain/entity/credit_card_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

const Uuid _orderUuid = Uuid();

Object? _readOrderId(Map<dynamic, dynamic> json, String key) =>
    json['orderId'] ?? _orderUuid.v4();

CreditCardType _paymentMethodFromJson(Object? value) =>
    CreditCardType.values.firstWhere(
      (e) => e.toString() == 'CreditCardType.$value' || e.name == value,
      orElse: () => CreditCardType.visa,
    );

String _paymentMethodToJson(CreditCardType method) => method.name;

OrderStatus _orderStatusFromJson(Object? value) =>
    OrderStatus.values.firstWhere(
      (e) => e.toString() == 'OrderStatus.$value' || e.name == value,
      orElse: () => OrderStatus.received,
    );

String _orderStatusToJson(OrderStatus status) => status.name;

DateTime _placedAtFromJson(Object? value) => switch (value) {
  Timestamp t => t.toDate(),
  DateTime d => d,
  String s => DateTime.tryParse(s) ?? DateTime.now(),
  _ => DateTime.now(),
};

DateTime? _deliveredAtFromJson(Object? value) => switch (value) {
  Timestamp t => t.toDate(),
  DateTime d => d,
  String s => DateTime.tryParse(s),
  _ => null,
};

@freezed
abstract class OrderModel with _$OrderModel {
  const OrderModel._();

  const factory OrderModel({
    @JsonKey(readValue: _readOrderId) required String orderId,
    @Default('') String userId,
    @Default('') String restaurantId,
    @Default('') String cartID,
    @Default(0.0) double totalPrice,
    @Default('') String deliveryAddressId,
    @JsonKey(fromJson: _paymentMethodFromJson, toJson: _paymentMethodToJson)
    @Default(CreditCardType.visa)
    CreditCardType paymentMethod,
    @JsonKey(fromJson: _placedAtFromJson) required DateTime orderPlacedAt,
    @JsonKey(fromJson: _deliveredAtFromJson) DateTime? orderDeliveredAt,
    @JsonKey(fromJson: _orderStatusFromJson, toJson: _orderStatusToJson)
    @Default(OrderStatus.received)
    OrderStatus orderStatus,
    @Default(false) bool isPaid,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);

  factory OrderModel.fromEntity(OrderEntity entity) => OrderModel(
    orderId: entity.orderId,
    userId: entity.userId,
    restaurantId: entity.restaurantId,
    cartID: entity.cartID,
    totalPrice: entity.totalPrice,
    deliveryAddressId: entity.deliveryAddressId,
    paymentMethod: entity.paymentMethod,
    orderPlacedAt: entity.orderPlacedAt,
    orderDeliveredAt: entity.orderDeliveredAt,
    orderStatus: entity.orderStatus,
    isPaid: entity.isPaid,
  );

  OrderEntity toEntity() => OrderEntity(
    orderId: orderId,
    userId: userId,
    restaurantId: restaurantId,
    cartID: cartID,
    totalPrice: totalPrice,
    deliveryAddressId: deliveryAddressId,
    paymentMethod: paymentMethod,
    orderPlacedAt: orderPlacedAt,
    orderDeliveredAt: orderDeliveredAt,
    orderStatus: orderStatus,
    isPaid: isPaid,
  );
}
