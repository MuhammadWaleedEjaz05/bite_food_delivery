// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_details_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FoodDetailsState {

 String? get selectedSize; Set<String> get flavors; int get quantity; bool get submitting; FoodActionResult get result;
/// Create a copy of FoodDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodDetailsStateCopyWith<FoodDetailsState> get copyWith => _$FoodDetailsStateCopyWithImpl<FoodDetailsState>(this as FoodDetailsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FoodDetailsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodDetailsState&&(identical(other.selectedSize, _this.selectedSize) || other.selectedSize == _this.selectedSize)&&const DeepCollectionEquality().equals(other.flavors, _this.flavors)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.submitting, _this.submitting) || other.submitting == _this.submitting)&&(identical(other.result, _this.result) || other.result == _this.result));
}


@override
int get hashCode {
  final _this = this as FoodDetailsState;
  return Object.hash(runtimeType,_this.selectedSize,const DeepCollectionEquality().hash(_this.flavors),_this.quantity,_this.submitting,_this.result);
}

@override
String toString() {
  final _this = this as FoodDetailsState;
  return 'FoodDetailsState(selectedSize: ${_this.selectedSize}, flavors: ${_this.flavors}, quantity: ${_this.quantity}, submitting: ${_this.submitting}, result: ${_this.result})';
}


}

/// @nodoc
abstract mixin class $FoodDetailsStateCopyWith<$Res>  {
  factory $FoodDetailsStateCopyWith(FoodDetailsState value, $Res Function(FoodDetailsState) _then) = _$FoodDetailsStateCopyWithImpl;
@useResult
$Res call({
 String? selectedSize, Set<String> flavors, int quantity, bool submitting, FoodActionResult result
});




}
/// @nodoc
class _$FoodDetailsStateCopyWithImpl<$Res>
    implements $FoodDetailsStateCopyWith<$Res> {
  _$FoodDetailsStateCopyWithImpl(this._self, this._then);

  final FoodDetailsState _self;
  final $Res Function(FoodDetailsState) _then;

/// Create a copy of FoodDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedSize = freezed,Object? flavors = null,Object? quantity = null,Object? submitting = null,Object? result = null,}) {
  return _then(FoodDetailsState(
selectedSize: freezed == selectedSize ? _self.selectedSize : selectedSize // ignore: cast_nullable_to_non_nullable
as String?,flavors: null == flavors ? _self.flavors : flavors // ignore: cast_nullable_to_non_nullable
as Set<String>,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as FoodActionResult,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodDetailsState].
extension FoodDetailsStatePatterns on FoodDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodDetailsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodDetailsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodDetailsState value)  $default,){
final _that = this;
switch (_that) {
case _FoodDetailsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodDetailsState value)?  $default,){
final _that = this;
switch (_that) {
case _FoodDetailsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? selectedSize,  Set<String> flavors,  int quantity,  bool submitting,  FoodActionResult result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodDetailsState() when $default != null:
return $default(_that.selectedSize,_that.flavors,_that.quantity,_that.submitting,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? selectedSize,  Set<String> flavors,  int quantity,  bool submitting,  FoodActionResult result)  $default,) {final _that = this;
switch (_that) {
case _FoodDetailsState():
return $default(_that.selectedSize,_that.flavors,_that.quantity,_that.submitting,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? selectedSize,  Set<String> flavors,  int quantity,  bool submitting,  FoodActionResult result)?  $default,) {final _that = this;
switch (_that) {
case _FoodDetailsState() when $default != null:
return $default(_that.selectedSize,_that.flavors,_that.quantity,_that.submitting,_that.result);case _:
  return null;

}
}

}

/// @nodoc


class _FoodDetailsState implements FoodDetailsState {
  const _FoodDetailsState({this.selectedSize,  Set<String> flavors = const <String>{}, this.quantity = 1, this.submitting = false, this.result = FoodActionResult.idle}): _flavors = flavors;
  

@override final  String? selectedSize;
 final  Set<String> _flavors;
@override@JsonKey() Set<String> get flavors {
  if (_flavors is EqualUnmodifiableSetView) return _flavors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_flavors);
}

@override@JsonKey() final  int quantity;
@override@JsonKey() final  bool submitting;
@override@JsonKey() final  FoodActionResult result;

/// Create a copy of FoodDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodDetailsStateCopyWith<_FoodDetailsState> get copyWith => __$FoodDetailsStateCopyWithImpl<_FoodDetailsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodDetailsState&&(identical(other.selectedSize, selectedSize) || other.selectedSize == selectedSize)&&const DeepCollectionEquality().equals(other.flavors, _flavors)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode {
    return Object.hash(runtimeType,selectedSize,const DeepCollectionEquality().hash(_flavors),quantity,submitting,result);
}

@override
String toString() {
    return 'FoodDetailsState(selectedSize: $selectedSize, flavors: $flavors, quantity: $quantity, submitting: $submitting, result: $result)';
}


}

/// @nodoc
abstract mixin class _$FoodDetailsStateCopyWith<$Res> implements $FoodDetailsStateCopyWith<$Res> {
  factory _$FoodDetailsStateCopyWith(_FoodDetailsState value, $Res Function(_FoodDetailsState) _then) = __$FoodDetailsStateCopyWithImpl;
@override @useResult
$Res call({
 String? selectedSize, Set<String> flavors, int quantity, bool submitting, FoodActionResult result
});




}
/// @nodoc
class __$FoodDetailsStateCopyWithImpl<$Res>
    implements _$FoodDetailsStateCopyWith<$Res> {
  __$FoodDetailsStateCopyWithImpl(this._self, this._then);

  final _FoodDetailsState _self;
  final $Res Function(_FoodDetailsState) _then;

/// Create a copy of FoodDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedSize = freezed,Object? flavors = null,Object? quantity = null,Object? submitting = null,Object? result = null,}) {
  return _then(_FoodDetailsState(
selectedSize: freezed == selectedSize ? _self.selectedSize : selectedSize // ignore: cast_nullable_to_non_nullable
as String?,flavors: null == flavors ? _self._flavors : flavors // ignore: cast_nullable_to_non_nullable
as Set<String>,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as FoodActionResult,
  ));
}


}

// dart format on
