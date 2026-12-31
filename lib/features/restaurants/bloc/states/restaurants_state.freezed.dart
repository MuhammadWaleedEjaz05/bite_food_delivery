// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurants_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RestaurantsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RestaurantsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RestaurantsState()';
}


}

/// @nodoc
class $RestaurantsStateCopyWith<$Res>  {
$RestaurantsStateCopyWith(RestaurantsState _, $Res Function(RestaurantsState) __);
}


/// Adds pattern-matching-related methods to [RestaurantsState].
extension RestaurantsStatePatterns on RestaurantsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _RestaurantsInitial value)?  initial,TResult Function( _RestaurantsLoading value)?  loading,TResult Function( _RestaurantsLoaded value)?  loaded,TResult Function( _RestaurantsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestaurantsInitial() when initial != null:
return initial(_that);case _RestaurantsLoading() when loading != null:
return loading(_that);case _RestaurantsLoaded() when loaded != null:
return loaded(_that);case _RestaurantsError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _RestaurantsInitial value)  initial,required TResult Function( _RestaurantsLoading value)  loading,required TResult Function( _RestaurantsLoaded value)  loaded,required TResult Function( _RestaurantsError value)  error,}){
final _that = this;
switch (_that) {
case _RestaurantsInitial():
return initial(_that);case _RestaurantsLoading():
return loading(_that);case _RestaurantsLoaded():
return loaded(_that);case _RestaurantsError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _RestaurantsInitial value)?  initial,TResult? Function( _RestaurantsLoading value)?  loading,TResult? Function( _RestaurantsLoaded value)?  loaded,TResult? Function( _RestaurantsError value)?  error,}){
final _that = this;
switch (_that) {
case _RestaurantsInitial() when initial != null:
return initial(_that);case _RestaurantsLoading() when loading != null:
return loading(_that);case _RestaurantsLoaded() when loaded != null:
return loaded(_that);case _RestaurantsError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<RestaurantEntity> restaurants,  bool refreshing,  bool refreshFailed)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestaurantsInitial() when initial != null:
return initial();case _RestaurantsLoading() when loading != null:
return loading();case _RestaurantsLoaded() when loaded != null:
return loaded(_that.restaurants,_that.refreshing,_that.refreshFailed);case _RestaurantsError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<RestaurantEntity> restaurants,  bool refreshing,  bool refreshFailed)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _RestaurantsInitial():
return initial();case _RestaurantsLoading():
return loading();case _RestaurantsLoaded():
return loaded(_that.restaurants,_that.refreshing,_that.refreshFailed);case _RestaurantsError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<RestaurantEntity> restaurants,  bool refreshing,  bool refreshFailed)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _RestaurantsInitial() when initial != null:
return initial();case _RestaurantsLoading() when loading != null:
return loading();case _RestaurantsLoaded() when loaded != null:
return loaded(_that.restaurants,_that.refreshing,_that.refreshFailed);case _RestaurantsError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _RestaurantsInitial extends RestaurantsState {
  const _RestaurantsInitial(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RestaurantsState.initial()';
}


}




/// @nodoc


class _RestaurantsLoading extends RestaurantsState {
  const _RestaurantsLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RestaurantsState.loading()';
}


}




/// @nodoc


class _RestaurantsLoaded extends RestaurantsState {
  const _RestaurantsLoaded({required  List<RestaurantEntity> restaurants, this.refreshing = false, this.refreshFailed = false}): _restaurants = restaurants,super._();
  

 final  List<RestaurantEntity> _restaurants;
 List<RestaurantEntity> get restaurants {
  if (_restaurants is EqualUnmodifiableListView) return _restaurants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_restaurants);
}

@JsonKey() final  bool refreshing;
@JsonKey() final  bool refreshFailed;

/// Create a copy of RestaurantsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestaurantsLoadedCopyWith<_RestaurantsLoaded> get copyWith => __$RestaurantsLoadedCopyWithImpl<_RestaurantsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantsLoaded&&const DeepCollectionEquality().equals(other.restaurants, _restaurants)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.refreshFailed, refreshFailed) || other.refreshFailed == refreshFailed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_restaurants),refreshing,refreshFailed);
}

@override
String toString() {
    return 'RestaurantsState.loaded(restaurants: $restaurants, refreshing: $refreshing, refreshFailed: $refreshFailed)';
}


}

/// @nodoc
abstract mixin class _$RestaurantsLoadedCopyWith<$Res> implements $RestaurantsStateCopyWith<$Res> {
  factory _$RestaurantsLoadedCopyWith(_RestaurantsLoaded value, $Res Function(_RestaurantsLoaded) _then) = __$RestaurantsLoadedCopyWithImpl;
@useResult
$Res call({
 List<RestaurantEntity> restaurants, bool refreshing, bool refreshFailed
});




}
/// @nodoc
class __$RestaurantsLoadedCopyWithImpl<$Res>
    implements _$RestaurantsLoadedCopyWith<$Res> {
  __$RestaurantsLoadedCopyWithImpl(this._self, this._then);

  final _RestaurantsLoaded _self;
  final $Res Function(_RestaurantsLoaded) _then;

/// Create a copy of RestaurantsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restaurants = null,Object? refreshing = null,Object? refreshFailed = null,}) {
  return _then(_RestaurantsLoaded(
restaurants: null == restaurants ? _self._restaurants : restaurants // ignore: cast_nullable_to_non_nullable
as List<RestaurantEntity>,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,refreshFailed: null == refreshFailed ? _self.refreshFailed : refreshFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _RestaurantsError extends RestaurantsState {
  const _RestaurantsError({required this.message}): super._();
  

 final  String message;

/// Create a copy of RestaurantsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestaurantsErrorCopyWith<_RestaurantsError> get copyWith => __$RestaurantsErrorCopyWithImpl<_RestaurantsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'RestaurantsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$RestaurantsErrorCopyWith<$Res> implements $RestaurantsStateCopyWith<$Res> {
  factory _$RestaurantsErrorCopyWith(_RestaurantsError value, $Res Function(_RestaurantsError) _then) = __$RestaurantsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$RestaurantsErrorCopyWithImpl<$Res>
    implements _$RestaurantsErrorCopyWith<$Res> {
  __$RestaurantsErrorCopyWithImpl(this._self, this._then);

  final _RestaurantsError _self;
  final $Res Function(_RestaurantsError) _then;

/// Create a copy of RestaurantsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_RestaurantsError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
