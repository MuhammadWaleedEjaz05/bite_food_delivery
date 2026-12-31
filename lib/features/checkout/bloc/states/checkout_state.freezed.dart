// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutState {

 CheckoutQuoteEntity? get quote; bool get cardPending; bool get reviewing; bool get placing; bool get failed; bool get stale; String? get orderId;
/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutStateCopyWith<CheckoutState> get copyWith => _$CheckoutStateCopyWithImpl<CheckoutState>(this as CheckoutState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckoutState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutState&&(identical(other.quote, _this.quote) || other.quote == _this.quote)&&(identical(other.cardPending, _this.cardPending) || other.cardPending == _this.cardPending)&&(identical(other.reviewing, _this.reviewing) || other.reviewing == _this.reviewing)&&(identical(other.placing, _this.placing) || other.placing == _this.placing)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&(identical(other.stale, _this.stale) || other.stale == _this.stale)&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId));
}


@override
int get hashCode {
  final _this = this as CheckoutState;
  return Object.hash(runtimeType,_this.quote,_this.cardPending,_this.reviewing,_this.placing,_this.failed,_this.stale,_this.orderId);
}

@override
String toString() {
  final _this = this as CheckoutState;
  return 'CheckoutState(quote: ${_this.quote}, cardPending: ${_this.cardPending}, reviewing: ${_this.reviewing}, placing: ${_this.placing}, failed: ${_this.failed}, stale: ${_this.stale}, orderId: ${_this.orderId})';
}


}

/// @nodoc
abstract mixin class $CheckoutStateCopyWith<$Res>  {
  factory $CheckoutStateCopyWith(CheckoutState value, $Res Function(CheckoutState) _then) = _$CheckoutStateCopyWithImpl;
@useResult
$Res call({
 CheckoutQuoteEntity? quote, bool cardPending, bool reviewing, bool placing, bool failed, bool stale, String? orderId
});




}
/// @nodoc
class _$CheckoutStateCopyWithImpl<$Res>
    implements $CheckoutStateCopyWith<$Res> {
  _$CheckoutStateCopyWithImpl(this._self, this._then);

  final CheckoutState _self;
  final $Res Function(CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quote = freezed,Object? cardPending = null,Object? reviewing = null,Object? placing = null,Object? failed = null,Object? stale = null,Object? orderId = freezed,}) {
  return _then(CheckoutState(
quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as CheckoutQuoteEntity?,cardPending: null == cardPending ? _self.cardPending : cardPending // ignore: cast_nullable_to_non_nullable
as bool,reviewing: null == reviewing ? _self.reviewing : reviewing // ignore: cast_nullable_to_non_nullable
as bool,placing: null == placing ? _self.placing : placing // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckoutState].
extension CheckoutStatePatterns on CheckoutState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutState value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutState value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CheckoutQuoteEntity? quote,  bool cardPending,  bool reviewing,  bool placing,  bool failed,  bool stale,  String? orderId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.quote,_that.cardPending,_that.reviewing,_that.placing,_that.failed,_that.stale,_that.orderId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CheckoutQuoteEntity? quote,  bool cardPending,  bool reviewing,  bool placing,  bool failed,  bool stale,  String? orderId)  $default,) {final _that = this;
switch (_that) {
case _CheckoutState():
return $default(_that.quote,_that.cardPending,_that.reviewing,_that.placing,_that.failed,_that.stale,_that.orderId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CheckoutQuoteEntity? quote,  bool cardPending,  bool reviewing,  bool placing,  bool failed,  bool stale,  String? orderId)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.quote,_that.cardPending,_that.reviewing,_that.placing,_that.failed,_that.stale,_that.orderId);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutState extends CheckoutState {
  const _CheckoutState({this.quote, this.cardPending = false, this.reviewing = false, this.placing = false, this.failed = false, this.stale = false, this.orderId}): super._();
  

@override final  CheckoutQuoteEntity? quote;
@override@JsonKey() final  bool cardPending;
@override@JsonKey() final  bool reviewing;
@override@JsonKey() final  bool placing;
@override@JsonKey() final  bool failed;
@override@JsonKey() final  bool stale;
@override final  String? orderId;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutStateCopyWith<_CheckoutState> get copyWith => __$CheckoutStateCopyWithImpl<_CheckoutState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutState&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.cardPending, cardPending) || other.cardPending == cardPending)&&(identical(other.reviewing, reviewing) || other.reviewing == reviewing)&&(identical(other.placing, placing) || other.placing == placing)&&(identical(other.failed, failed) || other.failed == failed)&&(identical(other.stale, stale) || other.stale == stale)&&(identical(other.orderId, orderId) || other.orderId == orderId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quote,cardPending,reviewing,placing,failed,stale,orderId);
}

@override
String toString() {
    return 'CheckoutState(quote: $quote, cardPending: $cardPending, reviewing: $reviewing, placing: $placing, failed: $failed, stale: $stale, orderId: $orderId)';
}


}

/// @nodoc
abstract mixin class _$CheckoutStateCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$CheckoutStateCopyWith(_CheckoutState value, $Res Function(_CheckoutState) _then) = __$CheckoutStateCopyWithImpl;
@override @useResult
$Res call({
 CheckoutQuoteEntity? quote, bool cardPending, bool reviewing, bool placing, bool failed, bool stale, String? orderId
});




}
/// @nodoc
class __$CheckoutStateCopyWithImpl<$Res>
    implements _$CheckoutStateCopyWith<$Res> {
  __$CheckoutStateCopyWithImpl(this._self, this._then);

  final _CheckoutState _self;
  final $Res Function(_CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quote = freezed,Object? cardPending = null,Object? reviewing = null,Object? placing = null,Object? failed = null,Object? stale = null,Object? orderId = freezed,}) {
  return _then(_CheckoutState(
quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as CheckoutQuoteEntity?,cardPending: null == cardPending ? _self.cardPending : cardPending // ignore: cast_nullable_to_non_nullable
as bool,reviewing: null == reviewing ? _self.reviewing : reviewing // ignore: cast_nullable_to_non_nullable
as bool,placing: null == placing ? _self.placing : placing // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
