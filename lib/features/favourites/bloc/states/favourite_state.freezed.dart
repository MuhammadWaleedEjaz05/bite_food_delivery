// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favourite_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavouriteState {

 String? get userId; Set<String> get keys; Set<String> get pending; bool get loading; bool get failed;
/// Create a copy of FavouriteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavouriteStateCopyWith<FavouriteState> get copyWith => _$FavouriteStateCopyWithImpl<FavouriteState>(this as FavouriteState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FavouriteState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouriteState&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&const DeepCollectionEquality().equals(other.keys, _this.keys)&&const DeepCollectionEquality().equals(other.pending, _this.pending)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.failed, _this.failed) || other.failed == _this.failed));
}


@override
int get hashCode {
  final _this = this as FavouriteState;
  return Object.hash(runtimeType,_this.userId,const DeepCollectionEquality().hash(_this.keys),const DeepCollectionEquality().hash(_this.pending),_this.loading,_this.failed);
}

@override
String toString() {
  final _this = this as FavouriteState;
  return 'FavouriteState(userId: ${_this.userId}, keys: ${_this.keys}, pending: ${_this.pending}, loading: ${_this.loading}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $FavouriteStateCopyWith<$Res>  {
  factory $FavouriteStateCopyWith(FavouriteState value, $Res Function(FavouriteState) _then) = _$FavouriteStateCopyWithImpl;
@useResult
$Res call({
 String? userId, Set<String> keys, Set<String> pending, bool loading, bool failed
});




}
/// @nodoc
class _$FavouriteStateCopyWithImpl<$Res>
    implements $FavouriteStateCopyWith<$Res> {
  _$FavouriteStateCopyWithImpl(this._self, this._then);

  final FavouriteState _self;
  final $Res Function(FavouriteState) _then;

/// Create a copy of FavouriteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = freezed,Object? keys = null,Object? pending = null,Object? loading = null,Object? failed = null,}) {
  return _then(FavouriteState(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,keys: null == keys ? _self.keys : keys // ignore: cast_nullable_to_non_nullable
as Set<String>,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Set<String>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FavouriteState].
extension FavouriteStatePatterns on FavouriteState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavouriteState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavouriteState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavouriteState value)  $default,){
final _that = this;
switch (_that) {
case _FavouriteState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavouriteState value)?  $default,){
final _that = this;
switch (_that) {
case _FavouriteState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? userId,  Set<String> keys,  Set<String> pending,  bool loading,  bool failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavouriteState() when $default != null:
return $default(_that.userId,_that.keys,_that.pending,_that.loading,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? userId,  Set<String> keys,  Set<String> pending,  bool loading,  bool failed)  $default,) {final _that = this;
switch (_that) {
case _FavouriteState():
return $default(_that.userId,_that.keys,_that.pending,_that.loading,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? userId,  Set<String> keys,  Set<String> pending,  bool loading,  bool failed)?  $default,) {final _that = this;
switch (_that) {
case _FavouriteState() when $default != null:
return $default(_that.userId,_that.keys,_that.pending,_that.loading,_that.failed);case _:
  return null;

}
}

}

/// @nodoc


class _FavouriteState implements FavouriteState {
  const _FavouriteState({this.userId,  Set<String> keys = const <String>{},  Set<String> pending = const <String>{}, this.loading = false, this.failed = false}): _keys = keys,_pending = pending;
  

@override final  String? userId;
 final  Set<String> _keys;
@override@JsonKey() Set<String> get keys {
  if (_keys is EqualUnmodifiableSetView) return _keys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_keys);
}

 final  Set<String> _pending;
@override@JsonKey() Set<String> get pending {
  if (_pending is EqualUnmodifiableSetView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pending);
}

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool failed;

/// Create a copy of FavouriteState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavouriteStateCopyWith<_FavouriteState> get copyWith => __$FavouriteStateCopyWithImpl<_FavouriteState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavouriteState&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other.keys, _keys)&&const DeepCollectionEquality().equals(other.pending, _pending)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,const DeepCollectionEquality().hash(_keys),const DeepCollectionEquality().hash(_pending),loading,failed);
}

@override
String toString() {
    return 'FavouriteState(userId: $userId, keys: $keys, pending: $pending, loading: $loading, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$FavouriteStateCopyWith<$Res> implements $FavouriteStateCopyWith<$Res> {
  factory _$FavouriteStateCopyWith(_FavouriteState value, $Res Function(_FavouriteState) _then) = __$FavouriteStateCopyWithImpl;
@override @useResult
$Res call({
 String? userId, Set<String> keys, Set<String> pending, bool loading, bool failed
});




}
/// @nodoc
class __$FavouriteStateCopyWithImpl<$Res>
    implements _$FavouriteStateCopyWith<$Res> {
  __$FavouriteStateCopyWithImpl(this._self, this._then);

  final _FavouriteState _self;
  final $Res Function(_FavouriteState) _then;

/// Create a copy of FavouriteState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = freezed,Object? keys = null,Object? pending = null,Object? loading = null,Object? failed = null,}) {
  return _then(_FavouriteState(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,keys: null == keys ? _self._keys : keys // ignore: cast_nullable_to_non_nullable
as Set<String>,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as Set<String>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
