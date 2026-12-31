// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remember_me_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RememberMeState {

 bool get isRememberMe; String? get email;
/// Create a copy of RememberMeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RememberMeStateCopyWith<RememberMeState> get copyWith => _$RememberMeStateCopyWithImpl<RememberMeState>(this as RememberMeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RememberMeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RememberMeState&&(identical(other.isRememberMe, _this.isRememberMe) || other.isRememberMe == _this.isRememberMe)&&(identical(other.email, _this.email) || other.email == _this.email));
}


@override
int get hashCode {
  final _this = this as RememberMeState;
  return Object.hash(runtimeType,_this.isRememberMe,_this.email);
}

@override
String toString() {
  final _this = this as RememberMeState;
  return 'RememberMeState(isRememberMe: ${_this.isRememberMe}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $RememberMeStateCopyWith<$Res>  {
  factory $RememberMeStateCopyWith(RememberMeState value, $Res Function(RememberMeState) _then) = _$RememberMeStateCopyWithImpl;
@useResult
$Res call({
 bool isRememberMe, String? email
});




}
/// @nodoc
class _$RememberMeStateCopyWithImpl<$Res>
    implements $RememberMeStateCopyWith<$Res> {
  _$RememberMeStateCopyWithImpl(this._self, this._then);

  final RememberMeState _self;
  final $Res Function(RememberMeState) _then;

/// Create a copy of RememberMeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isRememberMe = null,Object? email = freezed,}) {
  return _then(RememberMeState(
isRememberMe: null == isRememberMe ? _self.isRememberMe : isRememberMe // ignore: cast_nullable_to_non_nullable
as bool,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RememberMeState].
extension RememberMeStatePatterns on RememberMeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RememberMeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RememberMeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RememberMeState value)  $default,){
final _that = this;
switch (_that) {
case _RememberMeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RememberMeState value)?  $default,){
final _that = this;
switch (_that) {
case _RememberMeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isRememberMe,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RememberMeState() when $default != null:
return $default(_that.isRememberMe,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isRememberMe,  String? email)  $default,) {final _that = this;
switch (_that) {
case _RememberMeState():
return $default(_that.isRememberMe,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isRememberMe,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _RememberMeState() when $default != null:
return $default(_that.isRememberMe,_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _RememberMeState implements RememberMeState {
  const _RememberMeState({this.isRememberMe = false, this.email});
  

@override@JsonKey() final  bool isRememberMe;
@override final  String? email;

/// Create a copy of RememberMeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RememberMeStateCopyWith<_RememberMeState> get copyWith => __$RememberMeStateCopyWithImpl<_RememberMeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RememberMeState&&(identical(other.isRememberMe, isRememberMe) || other.isRememberMe == isRememberMe)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isRememberMe,email);
}

@override
String toString() {
    return 'RememberMeState(isRememberMe: $isRememberMe, email: $email)';
}


}

/// @nodoc
abstract mixin class _$RememberMeStateCopyWith<$Res> implements $RememberMeStateCopyWith<$Res> {
  factory _$RememberMeStateCopyWith(_RememberMeState value, $Res Function(_RememberMeState) _then) = __$RememberMeStateCopyWithImpl;
@override @useResult
$Res call({
 bool isRememberMe, String? email
});




}
/// @nodoc
class __$RememberMeStateCopyWithImpl<$Res>
    implements _$RememberMeStateCopyWith<$Res> {
  __$RememberMeStateCopyWithImpl(this._self, this._then);

  final _RememberMeState _self;
  final $Res Function(_RememberMeState) _then;

/// Create a copy of RememberMeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isRememberMe = null,Object? email = freezed,}) {
  return _then(_RememberMeState(
isRememberMe: null == isRememberMe ? _self.isRememberMe : isRememberMe // ignore: cast_nullable_to_non_nullable
as bool,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
