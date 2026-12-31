// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserAuthState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UserAuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UserAuthState()';
}


}

/// @nodoc
class $UserAuthStateCopyWith<$Res>  {
$UserAuthStateCopyWith(UserAuthState _, $Res Function(UserAuthState) __);
}


/// Adds pattern-matching-related methods to [UserAuthState].
extension UserAuthStatePatterns on UserAuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UserAuthInitial value)?  initial,TResult Function( _UserLoggedIn value)?  loggedIn,TResult Function( _UserLoggedOut value)?  loggedOut,TResult Function( _UserLoading value)?  loading,TResult Function( _UserCreated value)?  created,TResult Function( _UserAuthError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserAuthInitial() when initial != null:
return initial(_that);case _UserLoggedIn() when loggedIn != null:
return loggedIn(_that);case _UserLoggedOut() when loggedOut != null:
return loggedOut(_that);case _UserLoading() when loading != null:
return loading(_that);case _UserCreated() when created != null:
return created(_that);case _UserAuthError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UserAuthInitial value)  initial,required TResult Function( _UserLoggedIn value)  loggedIn,required TResult Function( _UserLoggedOut value)  loggedOut,required TResult Function( _UserLoading value)  loading,required TResult Function( _UserCreated value)  created,required TResult Function( _UserAuthError value)  error,}){
final _that = this;
switch (_that) {
case _UserAuthInitial():
return initial(_that);case _UserLoggedIn():
return loggedIn(_that);case _UserLoggedOut():
return loggedOut(_that);case _UserLoading():
return loading(_that);case _UserCreated():
return created(_that);case _UserAuthError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UserAuthInitial value)?  initial,TResult? Function( _UserLoggedIn value)?  loggedIn,TResult? Function( _UserLoggedOut value)?  loggedOut,TResult? Function( _UserLoading value)?  loading,TResult? Function( _UserCreated value)?  created,TResult? Function( _UserAuthError value)?  error,}){
final _that = this;
switch (_that) {
case _UserAuthInitial() when initial != null:
return initial(_that);case _UserLoggedIn() when loggedIn != null:
return loggedIn(_that);case _UserLoggedOut() when loggedOut != null:
return loggedOut(_that);case _UserLoading() when loading != null:
return loading(_that);case _UserCreated() when created != null:
return created(_that);case _UserAuthError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( UserEntity user)?  loggedIn,TResult Function()?  loggedOut,TResult Function()?  loading,TResult Function()?  created,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserAuthInitial() when initial != null:
return initial();case _UserLoggedIn() when loggedIn != null:
return loggedIn(_that.user);case _UserLoggedOut() when loggedOut != null:
return loggedOut();case _UserLoading() when loading != null:
return loading();case _UserCreated() when created != null:
return created();case _UserAuthError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( UserEntity user)  loggedIn,required TResult Function()  loggedOut,required TResult Function()  loading,required TResult Function()  created,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _UserAuthInitial():
return initial();case _UserLoggedIn():
return loggedIn(_that.user);case _UserLoggedOut():
return loggedOut();case _UserLoading():
return loading();case _UserCreated():
return created();case _UserAuthError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( UserEntity user)?  loggedIn,TResult? Function()?  loggedOut,TResult? Function()?  loading,TResult? Function()?  created,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _UserAuthInitial() when initial != null:
return initial();case _UserLoggedIn() when loggedIn != null:
return loggedIn(_that.user);case _UserLoggedOut() when loggedOut != null:
return loggedOut();case _UserLoading() when loading != null:
return loading();case _UserCreated() when created != null:
return created();case _UserAuthError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _UserAuthInitial implements UserAuthState {
  const _UserAuthInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserAuthInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UserAuthState.initial()';
}


}




/// @nodoc


class _UserLoggedIn implements UserAuthState {
  const _UserLoggedIn(this.user);
  

 final  UserEntity user;

/// Create a copy of UserAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserLoggedInCopyWith<_UserLoggedIn> get copyWith => __$UserLoggedInCopyWithImpl<_UserLoggedIn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserLoggedIn&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user);
}

@override
String toString() {
    return 'UserAuthState.loggedIn(user: $user)';
}


}

/// @nodoc
abstract mixin class _$UserLoggedInCopyWith<$Res> implements $UserAuthStateCopyWith<$Res> {
  factory _$UserLoggedInCopyWith(_UserLoggedIn value, $Res Function(_UserLoggedIn) _then) = __$UserLoggedInCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});




}
/// @nodoc
class __$UserLoggedInCopyWithImpl<$Res>
    implements _$UserLoggedInCopyWith<$Res> {
  __$UserLoggedInCopyWithImpl(this._self, this._then);

  final _UserLoggedIn _self;
  final $Res Function(_UserLoggedIn) _then;

/// Create a copy of UserAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_UserLoggedIn(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}


}

/// @nodoc


class _UserLoggedOut implements UserAuthState {
  const _UserLoggedOut();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserLoggedOut);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UserAuthState.loggedOut()';
}


}




/// @nodoc


class _UserLoading implements UserAuthState {
  const _UserLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UserAuthState.loading()';
}


}




/// @nodoc


class _UserCreated implements UserAuthState {
  const _UserCreated();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserCreated);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UserAuthState.created()';
}


}




/// @nodoc


class _UserAuthError implements UserAuthState {
  const _UserAuthError(this.message);
  

 final  String message;

/// Create a copy of UserAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserAuthErrorCopyWith<_UserAuthError> get copyWith => __$UserAuthErrorCopyWithImpl<_UserAuthError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserAuthError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'UserAuthState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$UserAuthErrorCopyWith<$Res> implements $UserAuthStateCopyWith<$Res> {
  factory _$UserAuthErrorCopyWith(_UserAuthError value, $Res Function(_UserAuthError) _then) = __$UserAuthErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UserAuthErrorCopyWithImpl<$Res>
    implements _$UserAuthErrorCopyWith<$Res> {
  __$UserAuthErrorCopyWithImpl(this._self, this._then);

  final _UserAuthError _self;
  final $Res Function(_UserAuthError) _then;

/// Create a copy of UserAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UserAuthError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
