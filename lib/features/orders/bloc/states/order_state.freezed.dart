// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrderState()';
}


}

/// @nodoc
class $OrderStateCopyWith<$Res>  {
$OrderStateCopyWith(OrderState _, $Res Function(OrderState) __);
}


/// Adds pattern-matching-related methods to [OrderState].
extension OrderStatePatterns on OrderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OrderInitial value)?  initial,TResult Function( _OrderLoading value)?  loading,TResult Function( _OrderPlaced value)?  placed,TResult Function( _OrderError value)?  error,TResult Function( _OrderHistoryLoaded value)?  historyLoaded,TResult Function( _OrderStatusUpdated value)?  statusUpdated,TResult Function( _ActiveOrderUpdated value)?  activeUpdated,TResult Function( _ActiveOrderDelivered value)?  activeDelivered,TResult Function( _OrderCancelled value)?  cancelled,TResult Function( _ReorderLoaded value)?  reorderLoaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderInitial() when initial != null:
return initial(_that);case _OrderLoading() when loading != null:
return loading(_that);case _OrderPlaced() when placed != null:
return placed(_that);case _OrderError() when error != null:
return error(_that);case _OrderHistoryLoaded() when historyLoaded != null:
return historyLoaded(_that);case _OrderStatusUpdated() when statusUpdated != null:
return statusUpdated(_that);case _ActiveOrderUpdated() when activeUpdated != null:
return activeUpdated(_that);case _ActiveOrderDelivered() when activeDelivered != null:
return activeDelivered(_that);case _OrderCancelled() when cancelled != null:
return cancelled(_that);case _ReorderLoaded() when reorderLoaded != null:
return reorderLoaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OrderInitial value)  initial,required TResult Function( _OrderLoading value)  loading,required TResult Function( _OrderPlaced value)  placed,required TResult Function( _OrderError value)  error,required TResult Function( _OrderHistoryLoaded value)  historyLoaded,required TResult Function( _OrderStatusUpdated value)  statusUpdated,required TResult Function( _ActiveOrderUpdated value)  activeUpdated,required TResult Function( _ActiveOrderDelivered value)  activeDelivered,required TResult Function( _OrderCancelled value)  cancelled,required TResult Function( _ReorderLoaded value)  reorderLoaded,}){
final _that = this;
switch (_that) {
case _OrderInitial():
return initial(_that);case _OrderLoading():
return loading(_that);case _OrderPlaced():
return placed(_that);case _OrderError():
return error(_that);case _OrderHistoryLoaded():
return historyLoaded(_that);case _OrderStatusUpdated():
return statusUpdated(_that);case _ActiveOrderUpdated():
return activeUpdated(_that);case _ActiveOrderDelivered():
return activeDelivered(_that);case _OrderCancelled():
return cancelled(_that);case _ReorderLoaded():
return reorderLoaded(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OrderInitial value)?  initial,TResult? Function( _OrderLoading value)?  loading,TResult? Function( _OrderPlaced value)?  placed,TResult? Function( _OrderError value)?  error,TResult? Function( _OrderHistoryLoaded value)?  historyLoaded,TResult? Function( _OrderStatusUpdated value)?  statusUpdated,TResult? Function( _ActiveOrderUpdated value)?  activeUpdated,TResult? Function( _ActiveOrderDelivered value)?  activeDelivered,TResult? Function( _OrderCancelled value)?  cancelled,TResult? Function( _ReorderLoaded value)?  reorderLoaded,}){
final _that = this;
switch (_that) {
case _OrderInitial() when initial != null:
return initial(_that);case _OrderLoading() when loading != null:
return loading(_that);case _OrderPlaced() when placed != null:
return placed(_that);case _OrderError() when error != null:
return error(_that);case _OrderHistoryLoaded() when historyLoaded != null:
return historyLoaded(_that);case _OrderStatusUpdated() when statusUpdated != null:
return statusUpdated(_that);case _ActiveOrderUpdated() when activeUpdated != null:
return activeUpdated(_that);case _ActiveOrderDelivered() when activeDelivered != null:
return activeDelivered(_that);case _OrderCancelled() when cancelled != null:
return cancelled(_that);case _ReorderLoaded() when reorderLoaded != null:
return reorderLoaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( OrderEntity order)?  placed,TResult Function( String message)?  error,TResult Function( List<OrderEntity> orders)?  historyLoaded,TResult Function( OrderEntity order)?  statusUpdated,TResult Function( OrderEntity order)?  activeUpdated,TResult Function( OrderEntity order)?  activeDelivered,TResult Function( OrderEntity order)?  cancelled,TResult Function( String cartID)?  reorderLoaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderInitial() when initial != null:
return initial();case _OrderLoading() when loading != null:
return loading();case _OrderPlaced() when placed != null:
return placed(_that.order);case _OrderError() when error != null:
return error(_that.message);case _OrderHistoryLoaded() when historyLoaded != null:
return historyLoaded(_that.orders);case _OrderStatusUpdated() when statusUpdated != null:
return statusUpdated(_that.order);case _ActiveOrderUpdated() when activeUpdated != null:
return activeUpdated(_that.order);case _ActiveOrderDelivered() when activeDelivered != null:
return activeDelivered(_that.order);case _OrderCancelled() when cancelled != null:
return cancelled(_that.order);case _ReorderLoaded() when reorderLoaded != null:
return reorderLoaded(_that.cartID);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( OrderEntity order)  placed,required TResult Function( String message)  error,required TResult Function( List<OrderEntity> orders)  historyLoaded,required TResult Function( OrderEntity order)  statusUpdated,required TResult Function( OrderEntity order)  activeUpdated,required TResult Function( OrderEntity order)  activeDelivered,required TResult Function( OrderEntity order)  cancelled,required TResult Function( String cartID)  reorderLoaded,}) {final _that = this;
switch (_that) {
case _OrderInitial():
return initial();case _OrderLoading():
return loading();case _OrderPlaced():
return placed(_that.order);case _OrderError():
return error(_that.message);case _OrderHistoryLoaded():
return historyLoaded(_that.orders);case _OrderStatusUpdated():
return statusUpdated(_that.order);case _ActiveOrderUpdated():
return activeUpdated(_that.order);case _ActiveOrderDelivered():
return activeDelivered(_that.order);case _OrderCancelled():
return cancelled(_that.order);case _ReorderLoaded():
return reorderLoaded(_that.cartID);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( OrderEntity order)?  placed,TResult? Function( String message)?  error,TResult? Function( List<OrderEntity> orders)?  historyLoaded,TResult? Function( OrderEntity order)?  statusUpdated,TResult? Function( OrderEntity order)?  activeUpdated,TResult? Function( OrderEntity order)?  activeDelivered,TResult? Function( OrderEntity order)?  cancelled,TResult? Function( String cartID)?  reorderLoaded,}) {final _that = this;
switch (_that) {
case _OrderInitial() when initial != null:
return initial();case _OrderLoading() when loading != null:
return loading();case _OrderPlaced() when placed != null:
return placed(_that.order);case _OrderError() when error != null:
return error(_that.message);case _OrderHistoryLoaded() when historyLoaded != null:
return historyLoaded(_that.orders);case _OrderStatusUpdated() when statusUpdated != null:
return statusUpdated(_that.order);case _ActiveOrderUpdated() when activeUpdated != null:
return activeUpdated(_that.order);case _ActiveOrderDelivered() when activeDelivered != null:
return activeDelivered(_that.order);case _OrderCancelled() when cancelled != null:
return cancelled(_that.order);case _ReorderLoaded() when reorderLoaded != null:
return reorderLoaded(_that.cartID);case _:
  return null;

}
}

}

/// @nodoc


class _OrderInitial implements OrderState {
  const _OrderInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrderState.initial()';
}


}




/// @nodoc


class _OrderLoading implements OrderState {
  const _OrderLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrderState.loading()';
}


}




/// @nodoc


class _OrderPlaced implements OrderState {
  const _OrderPlaced(this.order);
  

 final  OrderEntity order;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderPlacedCopyWith<_OrderPlaced> get copyWith => __$OrderPlacedCopyWithImpl<_OrderPlaced>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderPlaced&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order);
}

@override
String toString() {
    return 'OrderState.placed(order: $order)';
}


}

/// @nodoc
abstract mixin class _$OrderPlacedCopyWith<$Res> implements $OrderStateCopyWith<$Res> {
  factory _$OrderPlacedCopyWith(_OrderPlaced value, $Res Function(_OrderPlaced) _then) = __$OrderPlacedCopyWithImpl;
@useResult
$Res call({
 OrderEntity order
});




}
/// @nodoc
class __$OrderPlacedCopyWithImpl<$Res>
    implements _$OrderPlacedCopyWith<$Res> {
  __$OrderPlacedCopyWithImpl(this._self, this._then);

  final _OrderPlaced _self;
  final $Res Function(_OrderPlaced) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(_OrderPlaced(
null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderEntity,
  ));
}


}

/// @nodoc


class _OrderError implements OrderState {
  const _OrderError(this.message);
  

 final  String message;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderErrorCopyWith<_OrderError> get copyWith => __$OrderErrorCopyWithImpl<_OrderError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'OrderState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$OrderErrorCopyWith<$Res> implements $OrderStateCopyWith<$Res> {
  factory _$OrderErrorCopyWith(_OrderError value, $Res Function(_OrderError) _then) = __$OrderErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$OrderErrorCopyWithImpl<$Res>
    implements _$OrderErrorCopyWith<$Res> {
  __$OrderErrorCopyWithImpl(this._self, this._then);

  final _OrderError _self;
  final $Res Function(_OrderError) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_OrderError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OrderHistoryLoaded implements OrderState {
  const _OrderHistoryLoaded( List<OrderEntity> orders): _orders = orders;
  

 final  List<OrderEntity> _orders;
 List<OrderEntity> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}


/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderHistoryLoadedCopyWith<_OrderHistoryLoaded> get copyWith => __$OrderHistoryLoadedCopyWithImpl<_OrderHistoryLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderHistoryLoaded&&const DeepCollectionEquality().equals(other.orders, _orders));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders));
}

@override
String toString() {
    return 'OrderState.historyLoaded(orders: $orders)';
}


}

/// @nodoc
abstract mixin class _$OrderHistoryLoadedCopyWith<$Res> implements $OrderStateCopyWith<$Res> {
  factory _$OrderHistoryLoadedCopyWith(_OrderHistoryLoaded value, $Res Function(_OrderHistoryLoaded) _then) = __$OrderHistoryLoadedCopyWithImpl;
@useResult
$Res call({
 List<OrderEntity> orders
});




}
/// @nodoc
class __$OrderHistoryLoadedCopyWithImpl<$Res>
    implements _$OrderHistoryLoadedCopyWith<$Res> {
  __$OrderHistoryLoadedCopyWithImpl(this._self, this._then);

  final _OrderHistoryLoaded _self;
  final $Res Function(_OrderHistoryLoaded) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orders = null,}) {
  return _then(_OrderHistoryLoaded(
null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<OrderEntity>,
  ));
}


}

/// @nodoc


class _OrderStatusUpdated implements OrderState {
  const _OrderStatusUpdated(this.order);
  

 final  OrderEntity order;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderStatusUpdatedCopyWith<_OrderStatusUpdated> get copyWith => __$OrderStatusUpdatedCopyWithImpl<_OrderStatusUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderStatusUpdated&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order);
}

@override
String toString() {
    return 'OrderState.statusUpdated(order: $order)';
}


}

/// @nodoc
abstract mixin class _$OrderStatusUpdatedCopyWith<$Res> implements $OrderStateCopyWith<$Res> {
  factory _$OrderStatusUpdatedCopyWith(_OrderStatusUpdated value, $Res Function(_OrderStatusUpdated) _then) = __$OrderStatusUpdatedCopyWithImpl;
@useResult
$Res call({
 OrderEntity order
});




}
/// @nodoc
class __$OrderStatusUpdatedCopyWithImpl<$Res>
    implements _$OrderStatusUpdatedCopyWith<$Res> {
  __$OrderStatusUpdatedCopyWithImpl(this._self, this._then);

  final _OrderStatusUpdated _self;
  final $Res Function(_OrderStatusUpdated) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(_OrderStatusUpdated(
null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderEntity,
  ));
}


}

/// @nodoc


class _ActiveOrderUpdated implements OrderState {
  const _ActiveOrderUpdated(this.order);
  

 final  OrderEntity order;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveOrderUpdatedCopyWith<_ActiveOrderUpdated> get copyWith => __$ActiveOrderUpdatedCopyWithImpl<_ActiveOrderUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveOrderUpdated&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order);
}

@override
String toString() {
    return 'OrderState.activeUpdated(order: $order)';
}


}

/// @nodoc
abstract mixin class _$ActiveOrderUpdatedCopyWith<$Res> implements $OrderStateCopyWith<$Res> {
  factory _$ActiveOrderUpdatedCopyWith(_ActiveOrderUpdated value, $Res Function(_ActiveOrderUpdated) _then) = __$ActiveOrderUpdatedCopyWithImpl;
@useResult
$Res call({
 OrderEntity order
});




}
/// @nodoc
class __$ActiveOrderUpdatedCopyWithImpl<$Res>
    implements _$ActiveOrderUpdatedCopyWith<$Res> {
  __$ActiveOrderUpdatedCopyWithImpl(this._self, this._then);

  final _ActiveOrderUpdated _self;
  final $Res Function(_ActiveOrderUpdated) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(_ActiveOrderUpdated(
null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderEntity,
  ));
}


}

/// @nodoc


class _ActiveOrderDelivered implements OrderState {
  const _ActiveOrderDelivered(this.order);
  

 final  OrderEntity order;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveOrderDeliveredCopyWith<_ActiveOrderDelivered> get copyWith => __$ActiveOrderDeliveredCopyWithImpl<_ActiveOrderDelivered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveOrderDelivered&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order);
}

@override
String toString() {
    return 'OrderState.activeDelivered(order: $order)';
}


}

/// @nodoc
abstract mixin class _$ActiveOrderDeliveredCopyWith<$Res> implements $OrderStateCopyWith<$Res> {
  factory _$ActiveOrderDeliveredCopyWith(_ActiveOrderDelivered value, $Res Function(_ActiveOrderDelivered) _then) = __$ActiveOrderDeliveredCopyWithImpl;
@useResult
$Res call({
 OrderEntity order
});




}
/// @nodoc
class __$ActiveOrderDeliveredCopyWithImpl<$Res>
    implements _$ActiveOrderDeliveredCopyWith<$Res> {
  __$ActiveOrderDeliveredCopyWithImpl(this._self, this._then);

  final _ActiveOrderDelivered _self;
  final $Res Function(_ActiveOrderDelivered) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(_ActiveOrderDelivered(
null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderEntity,
  ));
}


}

/// @nodoc


class _OrderCancelled implements OrderState {
  const _OrderCancelled(this.order);
  

 final  OrderEntity order;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCancelledCopyWith<_OrderCancelled> get copyWith => __$OrderCancelledCopyWithImpl<_OrderCancelled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderCancelled&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order);
}

@override
String toString() {
    return 'OrderState.cancelled(order: $order)';
}


}

/// @nodoc
abstract mixin class _$OrderCancelledCopyWith<$Res> implements $OrderStateCopyWith<$Res> {
  factory _$OrderCancelledCopyWith(_OrderCancelled value, $Res Function(_OrderCancelled) _then) = __$OrderCancelledCopyWithImpl;
@useResult
$Res call({
 OrderEntity order
});




}
/// @nodoc
class __$OrderCancelledCopyWithImpl<$Res>
    implements _$OrderCancelledCopyWith<$Res> {
  __$OrderCancelledCopyWithImpl(this._self, this._then);

  final _OrderCancelled _self;
  final $Res Function(_OrderCancelled) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(_OrderCancelled(
null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderEntity,
  ));
}


}

/// @nodoc


class _ReorderLoaded implements OrderState {
  const _ReorderLoaded(this.cartID);
  

 final  String cartID;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReorderLoadedCopyWith<_ReorderLoaded> get copyWith => __$ReorderLoadedCopyWithImpl<_ReorderLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReorderLoaded&&(identical(other.cartID, cartID) || other.cartID == cartID));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cartID);
}

@override
String toString() {
    return 'OrderState.reorderLoaded(cartID: $cartID)';
}


}

/// @nodoc
abstract mixin class _$ReorderLoadedCopyWith<$Res> implements $OrderStateCopyWith<$Res> {
  factory _$ReorderLoadedCopyWith(_ReorderLoaded value, $Res Function(_ReorderLoaded) _then) = __$ReorderLoadedCopyWithImpl;
@useResult
$Res call({
 String cartID
});




}
/// @nodoc
class __$ReorderLoadedCopyWithImpl<$Res>
    implements _$ReorderLoadedCopyWith<$Res> {
  __$ReorderLoadedCopyWithImpl(this._self, this._then);

  final _ReorderLoaded _self;
  final $Res Function(_ReorderLoaded) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cartID = null,}) {
  return _then(_ReorderLoaded(
null == cartID ? _self.cartID : cartID // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
