// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_route_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogRouteState {

 CatalogRouteStatus get status; RestaurantEntity? get restaurant; FoodDetailArguments? get food;
/// Create a copy of CatalogRouteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogRouteStateCopyWith<CatalogRouteState> get copyWith => _$CatalogRouteStateCopyWithImpl<CatalogRouteState>(this as CatalogRouteState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogRouteState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogRouteState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.restaurant, _this.restaurant) || other.restaurant == _this.restaurant)&&(identical(other.food, _this.food) || other.food == _this.food));
}


@override
int get hashCode {
  final _this = this as CatalogRouteState;
  return Object.hash(runtimeType,_this.status,_this.restaurant,_this.food);
}

@override
String toString() {
  final _this = this as CatalogRouteState;
  return 'CatalogRouteState(status: ${_this.status}, restaurant: ${_this.restaurant}, food: ${_this.food})';
}


}

/// @nodoc
abstract mixin class $CatalogRouteStateCopyWith<$Res>  {
  factory $CatalogRouteStateCopyWith(CatalogRouteState value, $Res Function(CatalogRouteState) _then) = _$CatalogRouteStateCopyWithImpl;
@useResult
$Res call({
 CatalogRouteStatus status, RestaurantEntity? restaurant, FoodDetailArguments? food
});




}
/// @nodoc
class _$CatalogRouteStateCopyWithImpl<$Res>
    implements $CatalogRouteStateCopyWith<$Res> {
  _$CatalogRouteStateCopyWithImpl(this._self, this._then);

  final CatalogRouteState _self;
  final $Res Function(CatalogRouteState) _then;

/// Create a copy of CatalogRouteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? restaurant = freezed,Object? food = freezed,}) {
  return _then(CatalogRouteState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CatalogRouteStatus,restaurant: freezed == restaurant ? _self.restaurant : restaurant // ignore: cast_nullable_to_non_nullable
as RestaurantEntity?,food: freezed == food ? _self.food : food // ignore: cast_nullable_to_non_nullable
as FoodDetailArguments?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogRouteState].
extension CatalogRouteStatePatterns on CatalogRouteState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogRouteState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogRouteState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogRouteState value)  $default,){
final _that = this;
switch (_that) {
case _CatalogRouteState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogRouteState value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogRouteState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CatalogRouteStatus status,  RestaurantEntity? restaurant,  FoodDetailArguments? food)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogRouteState() when $default != null:
return $default(_that.status,_that.restaurant,_that.food);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CatalogRouteStatus status,  RestaurantEntity? restaurant,  FoodDetailArguments? food)  $default,) {final _that = this;
switch (_that) {
case _CatalogRouteState():
return $default(_that.status,_that.restaurant,_that.food);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CatalogRouteStatus status,  RestaurantEntity? restaurant,  FoodDetailArguments? food)?  $default,) {final _that = this;
switch (_that) {
case _CatalogRouteState() when $default != null:
return $default(_that.status,_that.restaurant,_that.food);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogRouteState implements CatalogRouteState {
  const _CatalogRouteState({this.status = CatalogRouteStatus.loading, this.restaurant, this.food});
  

@override@JsonKey() final  CatalogRouteStatus status;
@override final  RestaurantEntity? restaurant;
@override final  FoodDetailArguments? food;

/// Create a copy of CatalogRouteState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogRouteStateCopyWith<_CatalogRouteState> get copyWith => __$CatalogRouteStateCopyWithImpl<_CatalogRouteState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogRouteState&&(identical(other.status, status) || other.status == status)&&(identical(other.restaurant, restaurant) || other.restaurant == restaurant)&&(identical(other.food, food) || other.food == food));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,restaurant,food);
}

@override
String toString() {
    return 'CatalogRouteState(status: $status, restaurant: $restaurant, food: $food)';
}


}

/// @nodoc
abstract mixin class _$CatalogRouteStateCopyWith<$Res> implements $CatalogRouteStateCopyWith<$Res> {
  factory _$CatalogRouteStateCopyWith(_CatalogRouteState value, $Res Function(_CatalogRouteState) _then) = __$CatalogRouteStateCopyWithImpl;
@override @useResult
$Res call({
 CatalogRouteStatus status, RestaurantEntity? restaurant, FoodDetailArguments? food
});




}
/// @nodoc
class __$CatalogRouteStateCopyWithImpl<$Res>
    implements _$CatalogRouteStateCopyWith<$Res> {
  __$CatalogRouteStateCopyWithImpl(this._self, this._then);

  final _CatalogRouteState _self;
  final $Res Function(_CatalogRouteState) _then;

/// Create a copy of CatalogRouteState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? restaurant = freezed,Object? food = freezed,}) {
  return _then(_CatalogRouteState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CatalogRouteStatus,restaurant: freezed == restaurant ? _self.restaurant : restaurant // ignore: cast_nullable_to_non_nullable
as RestaurantEntity?,food: freezed == food ? _self.food : food // ignore: cast_nullable_to_non_nullable
as FoodDetailArguments?,
  ));
}


}

// dart format on
