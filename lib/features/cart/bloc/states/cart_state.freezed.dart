// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CartState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartState()';
}


}

/// @nodoc
class $CartStateCopyWith<$Res>  {
$CartStateCopyWith(CartState _, $Res Function(CartState) __);
}


/// Adds pattern-matching-related methods to [CartState].
extension CartStatePatterns on CartState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CartInitial value)?  initial,TResult Function( _CartLoading value)?  loading,TResult Function( _CartEmpty value)?  empty,TResult Function( _CartError value)?  error,TResult Function( _CartLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartInitial() when initial != null:
return initial(_that);case _CartLoading() when loading != null:
return loading(_that);case _CartEmpty() when empty != null:
return empty(_that);case _CartError() when error != null:
return error(_that);case _CartLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CartInitial value)  initial,required TResult Function( _CartLoading value)  loading,required TResult Function( _CartEmpty value)  empty,required TResult Function( _CartError value)  error,required TResult Function( _CartLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case _CartInitial():
return initial(_that);case _CartLoading():
return loading(_that);case _CartEmpty():
return empty(_that);case _CartError():
return error(_that);case _CartLoaded():
return loaded(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CartInitial value)?  initial,TResult? Function( _CartLoading value)?  loading,TResult? Function( _CartEmpty value)?  empty,TResult? Function( _CartError value)?  error,TResult? Function( _CartLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case _CartInitial() when initial != null:
return initial(_that);case _CartLoading() when loading != null:
return loading(_that);case _CartEmpty() when empty != null:
return empty(_that);case _CartError() when error != null:
return error(_that);case _CartLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  empty,TResult Function( String message)?  error,TResult Function( CartEntity cart,  Set<String> pending,  bool failed)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartInitial() when initial != null:
return initial();case _CartLoading() when loading != null:
return loading();case _CartEmpty() when empty != null:
return empty();case _CartError() when error != null:
return error(_that.message);case _CartLoaded() when loaded != null:
return loaded(_that.cart,_that.pending,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  empty,required TResult Function( String message)  error,required TResult Function( CartEntity cart,  Set<String> pending,  bool failed)  loaded,}) {final _that = this;
switch (_that) {
case _CartInitial():
return initial();case _CartLoading():
return loading();case _CartEmpty():
return empty();case _CartError():
return error(_that.message);case _CartLoaded():
return loaded(_that.cart,_that.pending,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  empty,TResult? Function( String message)?  error,TResult? Function( CartEntity cart,  Set<String> pending,  bool failed)?  loaded,}) {final _that = this;
switch (_that) {
case _CartInitial() when initial != null:
return initial();case _CartLoading() when loading != null:
return loading();case _CartEmpty() when empty != null:
return empty();case _CartError() when error != null:
return error(_that.message);case _CartLoaded() when loaded != null:
return loaded(_that.cart,_that.pending,_that.failed);case _:
  return null;

}
}

}

/// @nodoc


class _CartInitial extends CartState {
  const _CartInitial(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartState.initial()';
}


}




/// @nodoc


class _CartLoading extends CartState {
  const _CartLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartState.loading()';
}


}




/// @nodoc


class _CartEmpty extends CartState {
  const _CartEmpty(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartEmpty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartState.empty()';
}


}




/// @nodoc


class _CartError extends CartState {
  const _CartError({required this.message}): super._();
  

 final  String message;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartErrorCopyWith<_CartError> get copyWith => __$CartErrorCopyWithImpl<_CartError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'CartState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CartErrorCopyWith<$Res> implements $CartStateCopyWith<$Res> {
  factory _$CartErrorCopyWith(_CartError value, $Res Function(_CartError) _then) = __$CartErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CartErrorCopyWithImpl<$Res>
    implements _$CartErrorCopyWith<$Res> {
  __$CartErrorCopyWithImpl(this._self, this._then);

  final _CartError _self;
  final $Res Function(_CartError) _then;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CartError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CartLoaded extends CartState {
  const _CartLoaded({required this.cart,  Set<String> pending = const <String>{}, this.failed = false}): _pending = pending,super._();
  

 final  CartEntity cart;
 final  Set<String> _pending;
@JsonKey() Set<String> get pending {
  if (_pending is EqualUnmodifiableSetView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pending);
}

@JsonKey() final  bool failed;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartLoadedCopyWith<_CartLoaded> get copyWith => __$CartLoadedCopyWithImpl<_CartLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartLoaded&&(identical(other.cart, cart) || other.cart == cart)&&const DeepCollectionEquality().equals(other.pending, _pending)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cart,const DeepCollectionEquality().hash(_pending),failed);
}

@override
String toString() {
    return 'CartState.loaded(cart: $cart, pending: $pending, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$CartLoadedCopyWith<$Res> implements $CartStateCopyWith<$Res> {
  factory _$CartLoadedCopyWith(_CartLoaded value, $Res Function(_CartLoaded) _then) = __$CartLoadedCopyWithImpl;
@useResult
$Res call({
 CartEntity cart, Set<String> pending, bool failed
});




}
/// @nodoc
class __$CartLoadedCopyWithImpl<$Res>
    implements _$CartLoadedCopyWith<$Res> {
  __$CartLoadedCopyWithImpl(this._self, this._then);

  final _CartLoaded _self;
  final $Res Function(_CartLoaded) _then;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cart = null,Object? pending = null,Object? failed = null,}) {
  return _then(_CartLoaded(
cart: null == cart ? _self.cart : cart // ignore: cast_nullable_to_non_nullable
as CartEntity,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as Set<String>,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
