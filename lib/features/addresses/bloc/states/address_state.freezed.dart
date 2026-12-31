// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddressState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddressState()';
}


}

/// @nodoc
class $AddressStateCopyWith<$Res>  {
$AddressStateCopyWith(AddressState _, $Res Function(AddressState) __);
}


/// Adds pattern-matching-related methods to [AddressState].
extension AddressStatePatterns on AddressState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AddressInitial value)?  initial,TResult Function( _AddressLoading value)?  loading,TResult Function( _AddressesLoaded value)?  loaded,TResult Function( _AddressSelected value)?  selected,TResult Function( _AddressError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressInitial() when initial != null:
return initial(_that);case _AddressLoading() when loading != null:
return loading(_that);case _AddressesLoaded() when loaded != null:
return loaded(_that);case _AddressSelected() when selected != null:
return selected(_that);case _AddressError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AddressInitial value)  initial,required TResult Function( _AddressLoading value)  loading,required TResult Function( _AddressesLoaded value)  loaded,required TResult Function( _AddressSelected value)  selected,required TResult Function( _AddressError value)  error,}){
final _that = this;
switch (_that) {
case _AddressInitial():
return initial(_that);case _AddressLoading():
return loading(_that);case _AddressesLoaded():
return loaded(_that);case _AddressSelected():
return selected(_that);case _AddressError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AddressInitial value)?  initial,TResult? Function( _AddressLoading value)?  loading,TResult? Function( _AddressesLoaded value)?  loaded,TResult? Function( _AddressSelected value)?  selected,TResult? Function( _AddressError value)?  error,}){
final _that = this;
switch (_that) {
case _AddressInitial() when initial != null:
return initial(_that);case _AddressLoading() when loading != null:
return loading(_that);case _AddressesLoaded() when loaded != null:
return loaded(_that);case _AddressSelected() when selected != null:
return selected(_that);case _AddressError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<AddressEntity> addresses,  AddressEntity? selectedAddress)?  loaded,TResult Function( AddressEntity selectedAddress)?  selected,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressInitial() when initial != null:
return initial();case _AddressLoading() when loading != null:
return loading();case _AddressesLoaded() when loaded != null:
return loaded(_that.addresses,_that.selectedAddress);case _AddressSelected() when selected != null:
return selected(_that.selectedAddress);case _AddressError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<AddressEntity> addresses,  AddressEntity? selectedAddress)  loaded,required TResult Function( AddressEntity selectedAddress)  selected,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _AddressInitial():
return initial();case _AddressLoading():
return loading();case _AddressesLoaded():
return loaded(_that.addresses,_that.selectedAddress);case _AddressSelected():
return selected(_that.selectedAddress);case _AddressError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<AddressEntity> addresses,  AddressEntity? selectedAddress)?  loaded,TResult? Function( AddressEntity selectedAddress)?  selected,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _AddressInitial() when initial != null:
return initial();case _AddressLoading() when loading != null:
return loading();case _AddressesLoaded() when loaded != null:
return loaded(_that.addresses,_that.selectedAddress);case _AddressSelected() when selected != null:
return selected(_that.selectedAddress);case _AddressError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _AddressInitial implements AddressState {
  const _AddressInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddressState.initial()';
}


}




/// @nodoc


class _AddressLoading implements AddressState {
  const _AddressLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddressState.loading()';
}


}




/// @nodoc


class _AddressesLoaded implements AddressState {
  const _AddressesLoaded({required  List<AddressEntity> addresses, this.selectedAddress}): _addresses = addresses;
  

 final  List<AddressEntity> _addresses;
 List<AddressEntity> get addresses {
  if (_addresses is EqualUnmodifiableListView) return _addresses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addresses);
}

 final  AddressEntity? selectedAddress;

/// Create a copy of AddressState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressesLoadedCopyWith<_AddressesLoaded> get copyWith => __$AddressesLoadedCopyWithImpl<_AddressesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressesLoaded&&const DeepCollectionEquality().equals(other.addresses, _addresses)&&(identical(other.selectedAddress, selectedAddress) || other.selectedAddress == selectedAddress));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_addresses),selectedAddress);
}

@override
String toString() {
    return 'AddressState.loaded(addresses: $addresses, selectedAddress: $selectedAddress)';
}


}

/// @nodoc
abstract mixin class _$AddressesLoadedCopyWith<$Res> implements $AddressStateCopyWith<$Res> {
  factory _$AddressesLoadedCopyWith(_AddressesLoaded value, $Res Function(_AddressesLoaded) _then) = __$AddressesLoadedCopyWithImpl;
@useResult
$Res call({
 List<AddressEntity> addresses, AddressEntity? selectedAddress
});




}
/// @nodoc
class __$AddressesLoadedCopyWithImpl<$Res>
    implements _$AddressesLoadedCopyWith<$Res> {
  __$AddressesLoadedCopyWithImpl(this._self, this._then);

  final _AddressesLoaded _self;
  final $Res Function(_AddressesLoaded) _then;

/// Create a copy of AddressState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? addresses = null,Object? selectedAddress = freezed,}) {
  return _then(_AddressesLoaded(
addresses: null == addresses ? _self._addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<AddressEntity>,selectedAddress: freezed == selectedAddress ? _self.selectedAddress : selectedAddress // ignore: cast_nullable_to_non_nullable
as AddressEntity?,
  ));
}


}

/// @nodoc


class _AddressSelected implements AddressState {
  const _AddressSelected({required this.selectedAddress});
  

 final  AddressEntity selectedAddress;

/// Create a copy of AddressState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressSelectedCopyWith<_AddressSelected> get copyWith => __$AddressSelectedCopyWithImpl<_AddressSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressSelected&&(identical(other.selectedAddress, selectedAddress) || other.selectedAddress == selectedAddress));
}


@override
int get hashCode {
    return Object.hash(runtimeType,selectedAddress);
}

@override
String toString() {
    return 'AddressState.selected(selectedAddress: $selectedAddress)';
}


}

/// @nodoc
abstract mixin class _$AddressSelectedCopyWith<$Res> implements $AddressStateCopyWith<$Res> {
  factory _$AddressSelectedCopyWith(_AddressSelected value, $Res Function(_AddressSelected) _then) = __$AddressSelectedCopyWithImpl;
@useResult
$Res call({
 AddressEntity selectedAddress
});




}
/// @nodoc
class __$AddressSelectedCopyWithImpl<$Res>
    implements _$AddressSelectedCopyWith<$Res> {
  __$AddressSelectedCopyWithImpl(this._self, this._then);

  final _AddressSelected _self;
  final $Res Function(_AddressSelected) _then;

/// Create a copy of AddressState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? selectedAddress = null,}) {
  return _then(_AddressSelected(
selectedAddress: null == selectedAddress ? _self.selectedAddress : selectedAddress // ignore: cast_nullable_to_non_nullable
as AddressEntity,
  ));
}


}

/// @nodoc


class _AddressError implements AddressState {
  const _AddressError({required this.message});
  

 final  String message;

/// Create a copy of AddressState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressErrorCopyWith<_AddressError> get copyWith => __$AddressErrorCopyWithImpl<_AddressError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'AddressState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$AddressErrorCopyWith<$Res> implements $AddressStateCopyWith<$Res> {
  factory _$AddressErrorCopyWith(_AddressError value, $Res Function(_AddressError) _then) = __$AddressErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AddressErrorCopyWithImpl<$Res>
    implements _$AddressErrorCopyWith<$Res> {
  __$AddressErrorCopyWithImpl(this._self, this._then);

  final _AddressError _self;
  final $Res Function(_AddressError) _then;

/// Create a copy of AddressState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_AddressError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
