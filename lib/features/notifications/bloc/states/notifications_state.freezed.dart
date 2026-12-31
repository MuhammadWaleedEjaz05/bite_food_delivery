// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsState()';
}


}

/// @nodoc
class $NotificationsStateCopyWith<$Res>  {
$NotificationsStateCopyWith(NotificationsState _, $Res Function(NotificationsState) __);
}


/// Adds pattern-matching-related methods to [NotificationsState].
extension NotificationsStatePatterns on NotificationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _NotificationsInitial value)?  initial,TResult Function( _NotificationsLoading value)?  loading,TResult Function( _NotificationsLoaded value)?  loaded,TResult Function( _NotificationsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationsInitial() when initial != null:
return initial(_that);case _NotificationsLoading() when loading != null:
return loading(_that);case _NotificationsLoaded() when loaded != null:
return loaded(_that);case _NotificationsError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _NotificationsInitial value)  initial,required TResult Function( _NotificationsLoading value)  loading,required TResult Function( _NotificationsLoaded value)  loaded,required TResult Function( _NotificationsError value)  error,}){
final _that = this;
switch (_that) {
case _NotificationsInitial():
return initial(_that);case _NotificationsLoading():
return loading(_that);case _NotificationsLoaded():
return loaded(_that);case _NotificationsError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _NotificationsInitial value)?  initial,TResult? Function( _NotificationsLoading value)?  loading,TResult? Function( _NotificationsLoaded value)?  loaded,TResult? Function( _NotificationsError value)?  error,}){
final _that = this;
switch (_that) {
case _NotificationsInitial() when initial != null:
return initial(_that);case _NotificationsLoading() when loading != null:
return loading(_that);case _NotificationsLoaded() when loaded != null:
return loaded(_that);case _NotificationsError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<NotificationEntity> notifications)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationsInitial() when initial != null:
return initial();case _NotificationsLoading() when loading != null:
return loading();case _NotificationsLoaded() when loaded != null:
return loaded(_that.notifications);case _NotificationsError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<NotificationEntity> notifications)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _NotificationsInitial():
return initial();case _NotificationsLoading():
return loading();case _NotificationsLoaded():
return loaded(_that.notifications);case _NotificationsError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<NotificationEntity> notifications)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _NotificationsInitial() when initial != null:
return initial();case _NotificationsLoading() when loading != null:
return loading();case _NotificationsLoaded() when loaded != null:
return loaded(_that.notifications);case _NotificationsError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationsInitial implements NotificationsState {
  const _NotificationsInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsState.initial()';
}


}




/// @nodoc


class _NotificationsLoading implements NotificationsState {
  const _NotificationsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsState.loading()';
}


}




/// @nodoc


class _NotificationsLoaded implements NotificationsState {
  const _NotificationsLoaded( List<NotificationEntity> notifications): _notifications = notifications;
  

 final  List<NotificationEntity> _notifications;
 List<NotificationEntity> get notifications {
  if (_notifications is EqualUnmodifiableListView) return _notifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notifications);
}


/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsLoadedCopyWith<_NotificationsLoaded> get copyWith => __$NotificationsLoadedCopyWithImpl<_NotificationsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsLoaded&&const DeepCollectionEquality().equals(other.notifications, _notifications));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notifications));
}

@override
String toString() {
    return 'NotificationsState.loaded(notifications: $notifications)';
}


}

/// @nodoc
abstract mixin class _$NotificationsLoadedCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$NotificationsLoadedCopyWith(_NotificationsLoaded value, $Res Function(_NotificationsLoaded) _then) = __$NotificationsLoadedCopyWithImpl;
@useResult
$Res call({
 List<NotificationEntity> notifications
});




}
/// @nodoc
class __$NotificationsLoadedCopyWithImpl<$Res>
    implements _$NotificationsLoadedCopyWith<$Res> {
  __$NotificationsLoadedCopyWithImpl(this._self, this._then);

  final _NotificationsLoaded _self;
  final $Res Function(_NotificationsLoaded) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notifications = null,}) {
  return _then(_NotificationsLoaded(
null == notifications ? _self._notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<NotificationEntity>,
  ));
}


}

/// @nodoc


class _NotificationsError implements NotificationsState {
  const _NotificationsError(this.message);
  

 final  String message;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsErrorCopyWith<_NotificationsError> get copyWith => __$NotificationsErrorCopyWithImpl<_NotificationsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'NotificationsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$NotificationsErrorCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$NotificationsErrorCopyWith(_NotificationsError value, $Res Function(_NotificationsError) _then) = __$NotificationsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$NotificationsErrorCopyWithImpl<$Res>
    implements _$NotificationsErrorCopyWith<$Res> {
  __$NotificationsErrorCopyWithImpl(this._self, this._then);

  final _NotificationsError _self;
  final $Res Function(_NotificationsError) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NotificationsError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
