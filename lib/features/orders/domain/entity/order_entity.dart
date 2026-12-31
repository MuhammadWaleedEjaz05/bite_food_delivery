import 'package:bite_food_delivery/features/payments/domain/entity/credit_card_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

enum OrderStatus { received, preparing, dispatched, delivered, cancelled }

const Uuid _uuid = Uuid();

class OrderEntity extends Equatable {
  final String orderId;
  final String userId;
  final String restaurantId;
  final String cartID;
  final double totalPrice;
  final String deliveryAddressId;
  final CreditCardType paymentMethod;
  final DateTime orderPlacedAt;
  final DateTime? orderDeliveredAt;
  final OrderStatus orderStatus;
  final bool isPaid;

  OrderEntity({
    String? orderId,
    required this.userId,
    required this.restaurantId,
    required this.cartID,
    required this.totalPrice,
    required this.deliveryAddressId,
    required this.paymentMethod,
    DateTime? orderPlacedAt,
    this.orderDeliveredAt,
    OrderStatus? orderStatus,
    bool? isPaid,
  }) : orderId = orderId ?? _uuid.v4(),
       orderPlacedAt = orderPlacedAt ?? DateTime.now(),
       orderStatus = orderStatus ?? OrderStatus.received,
       isPaid = isPaid ?? false;

  OrderEntity copyWith({
    String? orderId,
    String? userId,
    String? restaurantId,
    String? cartID,
    double? totalPrice,
    String? deliveryAddressId,
    CreditCardType? paymentMethod,
    DateTime? orderPlacedAt,
    DateTime? orderDeliveredAt,
    OrderStatus? orderStatus,
    bool? isPaid,
  }) {
    return OrderEntity(
      orderId: orderId ?? this.orderId,
      userId: userId ?? this.userId,
      restaurantId: restaurantId ?? this.restaurantId,
      cartID: cartID ?? this.cartID,
      totalPrice: totalPrice ?? this.totalPrice,
      deliveryAddressId: deliveryAddressId ?? this.deliveryAddressId,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      orderPlacedAt: orderPlacedAt ?? this.orderPlacedAt,
      orderDeliveredAt: orderDeliveredAt ?? this.orderDeliveredAt,
      orderStatus: orderStatus ?? this.orderStatus,
      isPaid: isPaid ?? this.isPaid,
    );
  }

  @override
  List<Object?> get props => [
    orderId,
    userId,
    restaurantId,
    cartID,
    totalPrice,
    deliveryAddressId,
    paymentMethod,
    orderPlacedAt,
    orderDeliveredAt,
    orderStatus,
    isPaid,
  ];
}
