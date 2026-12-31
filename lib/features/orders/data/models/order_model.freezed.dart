// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderModel {

@JsonKey(readValue: _readOrderId) String get orderId; String get userId; String get restaurantId; String get cartID; double get totalPrice; String get deliveryAddressId;@JsonKey(fromJson: _paymentMethodFromJson, toJson: _paymentMethodToJson) CreditCardType get paymentMethod;@JsonKey(fromJson: _placedAtFromJson) DateTime get orderPlacedAt;@JsonKey(fromJson: _deliveredAtFromJson) DateTime? get orderDeliveredAt;@JsonKey(fromJson: _orderStatusFromJson, toJson: _orderStatusToJson) OrderStatus get orderStatus; bool get isPaid;
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderModelCopyWith<OrderModel> get copyWith => _$OrderModelCopyWithImpl<OrderModel>(this as OrderModel, _$identity);

  /// Serializes this OrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderModel&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.restaurantId, _this.restaurantId) || other.restaurantId == _this.restaurantId)&&(identical(other.cartID, _this.cartID) || other.cartID == _this.cartID)&&(identical(other.totalPrice, _this.totalPrice) || other.totalPrice == _this.totalPrice)&&(identical(other.deliveryAddressId, _this.deliveryAddressId) || other.deliveryAddressId == _this.deliveryAddressId)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.orderPlacedAt, _this.orderPlacedAt) || other.orderPlacedAt == _this.orderPlacedAt)&&(identical(other.orderDeliveredAt, _this.orderDeliveredAt) || other.orderDeliveredAt == _this.orderDeliveredAt)&&(identical(other.orderStatus, _this.orderStatus) || other.orderStatus == _this.orderStatus)&&(identical(other.isPaid, _this.isPaid) || other.isPaid == _this.isPaid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderModel;
  return Object.hash(runtimeType,_this.orderId,_this.userId,_this.restaurantId,_this.cartID,_this.totalPrice,_this.deliveryAddressId,_this.paymentMethod,_this.orderPlacedAt,_this.orderDeliveredAt,_this.orderStatus,_this.isPaid);
}

@override
String toString() {
  final _this = this as OrderModel;
  return 'OrderModel(orderId: ${_this.orderId}, userId: ${_this.userId}, restaurantId: ${_this.restaurantId}, cartID: ${_this.cartID}, totalPrice: ${_this.totalPrice}, deliveryAddressId: ${_this.deliveryAddressId}, paymentMethod: ${_this.paymentMethod}, orderPlacedAt: ${_this.orderPlacedAt}, orderDeliveredAt: ${_this.orderDeliveredAt}, orderStatus: ${_this.orderStatus}, isPaid: ${_this.isPaid})';
}


}

/// @nodoc
abstract mixin class $OrderModelCopyWith<$Res>  {
  factory $OrderModelCopyWith(OrderModel value, $Res Function(OrderModel) _then) = _$OrderModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(readValue: _readOrderId) String orderId, String userId, String restaurantId, String cartID, double totalPrice, String deliveryAddressId,@JsonKey(fromJson: _paymentMethodFromJson, toJson: _paymentMethodToJson) CreditCardType paymentMethod,@JsonKey(fromJson: _placedAtFromJson) DateTime orderPlacedAt,@JsonKey(fromJson: _deliveredAtFromJson) DateTime? orderDeliveredAt,@JsonKey(fromJson: _orderStatusFromJson, toJson: _orderStatusToJson) OrderStatus orderStatus, bool isPaid
});




}
/// @nodoc
class _$OrderModelCopyWithImpl<$Res>
    implements $OrderModelCopyWith<$Res> {
  _$OrderModelCopyWithImpl(this._self, this._then);

  final OrderModel _self;
  final $Res Function(OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? userId = null,Object? restaurantId = null,Object? cartID = null,Object? totalPrice = null,Object? deliveryAddressId = null,Object? paymentMethod = null,Object? orderPlacedAt = null,Object? orderDeliveredAt = freezed,Object? orderStatus = null,Object? isPaid = null,}) {
  return _then(OrderModel(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,cartID: null == cartID ? _self.cartID : cartID // ignore: cast_nullable_to_non_nullable
as String,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,deliveryAddressId: null == deliveryAddressId ? _self.deliveryAddressId : deliveryAddressId // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as CreditCardType,orderPlacedAt: null == orderPlacedAt ? _self.orderPlacedAt : orderPlacedAt // ignore: cast_nullable_to_non_nullable
as DateTime,orderDeliveredAt: freezed == orderDeliveredAt ? _self.orderDeliveredAt : orderDeliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,orderStatus: null == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as OrderStatus,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderModel].
extension OrderModelPatterns on OrderModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(readValue: _readOrderId)  String orderId,  String userId,  String restaurantId,  String cartID,  double totalPrice,  String deliveryAddressId, @JsonKey(fromJson: _paymentMethodFromJson, toJson: _paymentMethodToJson)  CreditCardType paymentMethod, @JsonKey(fromJson: _placedAtFromJson)  DateTime orderPlacedAt, @JsonKey(fromJson: _deliveredAtFromJson)  DateTime? orderDeliveredAt, @JsonKey(fromJson: _orderStatusFromJson, toJson: _orderStatusToJson)  OrderStatus orderStatus,  bool isPaid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.orderId,_that.userId,_that.restaurantId,_that.cartID,_that.totalPrice,_that.deliveryAddressId,_that.paymentMethod,_that.orderPlacedAt,_that.orderDeliveredAt,_that.orderStatus,_that.isPaid);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(readValue: _readOrderId)  String orderId,  String userId,  String restaurantId,  String cartID,  double totalPrice,  String deliveryAddressId, @JsonKey(fromJson: _paymentMethodFromJson, toJson: _paymentMethodToJson)  CreditCardType paymentMethod, @JsonKey(fromJson: _placedAtFromJson)  DateTime orderPlacedAt, @JsonKey(fromJson: _deliveredAtFromJson)  DateTime? orderDeliveredAt, @JsonKey(fromJson: _orderStatusFromJson, toJson: _orderStatusToJson)  OrderStatus orderStatus,  bool isPaid)  $default,) {final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that.orderId,_that.userId,_that.restaurantId,_that.cartID,_that.totalPrice,_that.deliveryAddressId,_that.paymentMethod,_that.orderPlacedAt,_that.orderDeliveredAt,_that.orderStatus,_that.isPaid);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(readValue: _readOrderId)  String orderId,  String userId,  String restaurantId,  String cartID,  double totalPrice,  String deliveryAddressId, @JsonKey(fromJson: _paymentMethodFromJson, toJson: _paymentMethodToJson)  CreditCardType paymentMethod, @JsonKey(fromJson: _placedAtFromJson)  DateTime orderPlacedAt, @JsonKey(fromJson: _deliveredAtFromJson)  DateTime? orderDeliveredAt, @JsonKey(fromJson: _orderStatusFromJson, toJson: _orderStatusToJson)  OrderStatus orderStatus,  bool isPaid)?  $default,) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.orderId,_that.userId,_that.restaurantId,_that.cartID,_that.totalPrice,_that.deliveryAddressId,_that.paymentMethod,_that.orderPlacedAt,_that.orderDeliveredAt,_that.orderStatus,_that.isPaid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderModel extends OrderModel {
  const _OrderModel({@JsonKey(readValue: _readOrderId) required this.orderId, this.userId = '', this.restaurantId = '', this.cartID = '', this.totalPrice = 0.0, this.deliveryAddressId = '', @JsonKey(fromJson: _paymentMethodFromJson, toJson: _paymentMethodToJson) this.paymentMethod = CreditCardType.visa, @JsonKey(fromJson: _placedAtFromJson) required this.orderPlacedAt, @JsonKey(fromJson: _deliveredAtFromJson) this.orderDeliveredAt, @JsonKey(fromJson: _orderStatusFromJson, toJson: _orderStatusToJson) this.orderStatus = OrderStatus.received, this.isPaid = false}): super._();
  factory _OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);

@override@JsonKey(readValue: _readOrderId) final  String orderId;
@override@JsonKey() final  String userId;
@override@JsonKey() final  String restaurantId;
@override@JsonKey() final  String cartID;
@override@JsonKey() final  double totalPrice;
@override@JsonKey() final  String deliveryAddressId;
@override@JsonKey(fromJson: _paymentMethodFromJson, toJson: _paymentMethodToJson) final  CreditCardType paymentMethod;
@override@JsonKey(fromJson: _placedAtFromJson) final  DateTime orderPlacedAt;
@override@JsonKey(fromJson: _deliveredAtFromJson) final  DateTime? orderDeliveredAt;
@override@JsonKey(fromJson: _orderStatusFromJson, toJson: _orderStatusToJson) final  OrderStatus orderStatus;
@override@JsonKey() final  bool isPaid;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderModelCopyWith<_OrderModel> get copyWith => __$OrderModelCopyWithImpl<_OrderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderModel&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.restaurantId, restaurantId) || other.restaurantId == restaurantId)&&(identical(other.cartID, cartID) || other.cartID == cartID)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.deliveryAddressId, deliveryAddressId) || other.deliveryAddressId == deliveryAddressId)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.orderPlacedAt, orderPlacedAt) || other.orderPlacedAt == orderPlacedAt)&&(identical(other.orderDeliveredAt, orderDeliveredAt) || other.orderDeliveredAt == orderDeliveredAt)&&(identical(other.orderStatus, orderStatus) || other.orderStatus == orderStatus)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderId,userId,restaurantId,cartID,totalPrice,deliveryAddressId,paymentMethod,orderPlacedAt,orderDeliveredAt,orderStatus,isPaid);
}

@override
String toString() {
    return 'OrderModel(orderId: $orderId, userId: $userId, restaurantId: $restaurantId, cartID: $cartID, totalPrice: $totalPrice, deliveryAddressId: $deliveryAddressId, paymentMethod: $paymentMethod, orderPlacedAt: $orderPlacedAt, orderDeliveredAt: $orderDeliveredAt, orderStatus: $orderStatus, isPaid: $isPaid)';
}


}

/// @nodoc
abstract mixin class _$OrderModelCopyWith<$Res> implements $OrderModelCopyWith<$Res> {
  factory _$OrderModelCopyWith(_OrderModel value, $Res Function(_OrderModel) _then) = __$OrderModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(readValue: _readOrderId) String orderId, String userId, String restaurantId, String cartID, double totalPrice, String deliveryAddressId,@JsonKey(fromJson: _paymentMethodFromJson, toJson: _paymentMethodToJson) CreditCardType paymentMethod,@JsonKey(fromJson: _placedAtFromJson) DateTime orderPlacedAt,@JsonKey(fromJson: _deliveredAtFromJson) DateTime? orderDeliveredAt,@JsonKey(fromJson: _orderStatusFromJson, toJson: _orderStatusToJson) OrderStatus orderStatus, bool isPaid
});




}
/// @nodoc
class __$OrderModelCopyWithImpl<$Res>
    implements _$OrderModelCopyWith<$Res> {
  __$OrderModelCopyWithImpl(this._self, this._then);

  final _OrderModel _self;
  final $Res Function(_OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? userId = null,Object? restaurantId = null,Object? cartID = null,Object? totalPrice = null,Object? deliveryAddressId = null,Object? paymentMethod = null,Object? orderPlacedAt = null,Object? orderDeliveredAt = freezed,Object? orderStatus = null,Object? isPaid = null,}) {
  return _then(_OrderModel(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,cartID: null == cartID ? _self.cartID : cartID // ignore: cast_nullable_to_non_nullable
as String,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,deliveryAddressId: null == deliveryAddressId ? _self.deliveryAddressId : deliveryAddressId // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as CreditCardType,orderPlacedAt: null == orderPlacedAt ? _self.orderPlacedAt : orderPlacedAt // ignore: cast_nullable_to_non_nullable
as DateTime,orderDeliveredAt: freezed == orderDeliveredAt ? _self.orderDeliveredAt : orderDeliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,orderStatus: null == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as OrderStatus,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
