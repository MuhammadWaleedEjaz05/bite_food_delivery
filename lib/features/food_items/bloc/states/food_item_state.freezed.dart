// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_item_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FoodItemState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FoodItemState()';
}


}

/// @nodoc
class $FoodItemStateCopyWith<$Res>  {
$FoodItemStateCopyWith(FoodItemState _, $Res Function(FoodItemState) __);
}


/// Adds pattern-matching-related methods to [FoodItemState].
extension FoodItemStatePatterns on FoodItemState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FoodItemInitial value)?  initial,TResult Function( _FoodItemLoading value)?  loading,TResult Function( _FoodItemLoaded value)?  loaded,TResult Function( _FoodItemError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemInitial() when initial != null:
return initial(_that);case _FoodItemLoading() when loading != null:
return loading(_that);case _FoodItemLoaded() when loaded != null:
return loaded(_that);case _FoodItemError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FoodItemInitial value)  initial,required TResult Function( _FoodItemLoading value)  loading,required TResult Function( _FoodItemLoaded value)  loaded,required TResult Function( _FoodItemError value)  error,}){
final _that = this;
switch (_that) {
case _FoodItemInitial():
return initial(_that);case _FoodItemLoading():
return loading(_that);case _FoodItemLoaded():
return loaded(_that);case _FoodItemError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FoodItemInitial value)?  initial,TResult? Function( _FoodItemLoading value)?  loading,TResult? Function( _FoodItemLoaded value)?  loaded,TResult? Function( _FoodItemError value)?  error,}){
final _that = this;
switch (_that) {
case _FoodItemInitial() when initial != null:
return initial(_that);case _FoodItemLoading() when loading != null:
return loading(_that);case _FoodItemLoaded() when loaded != null:
return loaded(_that);case _FoodItemError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<FoodItemEntity> foodItems)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemInitial() when initial != null:
return initial();case _FoodItemLoading() when loading != null:
return loading();case _FoodItemLoaded() when loaded != null:
return loaded(_that.foodItems);case _FoodItemError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<FoodItemEntity> foodItems)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _FoodItemInitial():
return initial();case _FoodItemLoading():
return loading();case _FoodItemLoaded():
return loaded(_that.foodItems);case _FoodItemError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<FoodItemEntity> foodItems)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _FoodItemInitial() when initial != null:
return initial();case _FoodItemLoading() when loading != null:
return loading();case _FoodItemLoaded() when loaded != null:
return loaded(_that.foodItems);case _FoodItemError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _FoodItemInitial implements FoodItemState {
  const _FoodItemInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FoodItemState.initial()';
}


}




/// @nodoc


class _FoodItemLoading implements FoodItemState {
  const _FoodItemLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FoodItemState.loading()';
}


}




/// @nodoc


class _FoodItemLoaded implements FoodItemState {
  const _FoodItemLoaded({required  List<FoodItemEntity> foodItems}): _foodItems = foodItems;
  

 final  List<FoodItemEntity> _foodItems;
 List<FoodItemEntity> get foodItems {
  if (_foodItems is EqualUnmodifiableListView) return _foodItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_foodItems);
}


/// Create a copy of FoodItemState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemLoadedCopyWith<_FoodItemLoaded> get copyWith => __$FoodItemLoadedCopyWithImpl<_FoodItemLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemLoaded&&const DeepCollectionEquality().equals(other.foodItems, _foodItems));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_foodItems));
}

@override
String toString() {
    return 'FoodItemState.loaded(foodItems: $foodItems)';
}


}

/// @nodoc
abstract mixin class _$FoodItemLoadedCopyWith<$Res> implements $FoodItemStateCopyWith<$Res> {
  factory _$FoodItemLoadedCopyWith(_FoodItemLoaded value, $Res Function(_FoodItemLoaded) _then) = __$FoodItemLoadedCopyWithImpl;
@useResult
$Res call({
 List<FoodItemEntity> foodItems
});




}
/// @nodoc
class __$FoodItemLoadedCopyWithImpl<$Res>
    implements _$FoodItemLoadedCopyWith<$Res> {
  __$FoodItemLoadedCopyWithImpl(this._self, this._then);

  final _FoodItemLoaded _self;
  final $Res Function(_FoodItemLoaded) _then;

/// Create a copy of FoodItemState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? foodItems = null,}) {
  return _then(_FoodItemLoaded(
foodItems: null == foodItems ? _self._foodItems : foodItems // ignore: cast_nullable_to_non_nullable
as List<FoodItemEntity>,
  ));
}


}

/// @nodoc


class _FoodItemError implements FoodItemState {
  const _FoodItemError({required this.message});
  

 final  String message;

/// Create a copy of FoodItemState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemErrorCopyWith<_FoodItemError> get copyWith => __$FoodItemErrorCopyWithImpl<_FoodItemError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'FoodItemState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$FoodItemErrorCopyWith<$Res> implements $FoodItemStateCopyWith<$Res> {
  factory _$FoodItemErrorCopyWith(_FoodItemError value, $Res Function(_FoodItemError) _then) = __$FoodItemErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$FoodItemErrorCopyWithImpl<$Res>
    implements _$FoodItemErrorCopyWith<$Res> {
  __$FoodItemErrorCopyWithImpl(this._self, this._then);

  final _FoodItemError _self;
  final $Res Function(_FoodItemError) _then;

/// Create a copy of FoodItemState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_FoodItemError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
