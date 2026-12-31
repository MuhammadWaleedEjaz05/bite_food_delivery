// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_quote_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutQuoteModel {

 String get id; bool get cardPending; String? get deliveryAddress; String get currency; int get subtotalMinor; int get deliveryMinor; int get platformFeeMinor; int get totalMinor; DateTime get expiresAt;
/// Create a copy of CheckoutQuoteModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutQuoteModelCopyWith<CheckoutQuoteModel> get copyWith => _$CheckoutQuoteModelCopyWithImpl<CheckoutQuoteModel>(this as CheckoutQuoteModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckoutQuoteModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutQuoteModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.cardPending, _this.cardPending) || other.cardPending == _this.cardPending)&&(identical(other.deliveryAddress, _this.deliveryAddress) || other.deliveryAddress == _this.deliveryAddress)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.subtotalMinor, _this.subtotalMinor) || other.subtotalMinor == _this.subtotalMinor)&&(identical(other.deliveryMinor, _this.deliveryMinor) || other.deliveryMinor == _this.deliveryMinor)&&(identical(other.platformFeeMinor, _this.platformFeeMinor) || other.platformFeeMinor == _this.platformFeeMinor)&&(identical(other.totalMinor, _this.totalMinor) || other.totalMinor == _this.totalMinor)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}


@override
int get hashCode {
  final _this = this as CheckoutQuoteModel;
  return Object.hash(runtimeType,_this.id,_this.cardPending,_this.deliveryAddress,_this.currency,_this.subtotalMinor,_this.deliveryMinor,_this.platformFeeMinor,_this.totalMinor,_this.expiresAt);
}

@override
String toString() {
  final _this = this as CheckoutQuoteModel;
  return 'CheckoutQuoteModel(id: ${_this.id}, cardPending: ${_this.cardPending}, deliveryAddress: ${_this.deliveryAddress}, currency: ${_this.currency}, subtotalMinor: ${_this.subtotalMinor}, deliveryMinor: ${_this.deliveryMinor}, platformFeeMinor: ${_this.platformFeeMinor}, totalMinor: ${_this.totalMinor}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $CheckoutQuoteModelCopyWith<$Res>  {
  factory $CheckoutQuoteModelCopyWith(CheckoutQuoteModel value, $Res Function(CheckoutQuoteModel) _then) = _$CheckoutQuoteModelCopyWithImpl;
@useResult
$Res call({
 String id, bool cardPending, String? deliveryAddress, String currency, int subtotalMinor, int deliveryMinor, int platformFeeMinor, int totalMinor, DateTime expiresAt
});




}
/// @nodoc
class _$CheckoutQuoteModelCopyWithImpl<$Res>
    implements $CheckoutQuoteModelCopyWith<$Res> {
  _$CheckoutQuoteModelCopyWithImpl(this._self, this._then);

  final CheckoutQuoteModel _self;
  final $Res Function(CheckoutQuoteModel) _then;

/// Create a copy of CheckoutQuoteModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? cardPending = null,Object? deliveryAddress = freezed,Object? currency = null,Object? subtotalMinor = null,Object? deliveryMinor = null,Object? platformFeeMinor = null,Object? totalMinor = null,Object? expiresAt = null,}) {
  return _then(CheckoutQuoteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,cardPending: null == cardPending ? _self.cardPending : cardPending // ignore: cast_nullable_to_non_nullable
as bool,deliveryAddress: freezed == deliveryAddress ? _self.deliveryAddress : deliveryAddress // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,subtotalMinor: null == subtotalMinor ? _self.subtotalMinor : subtotalMinor // ignore: cast_nullable_to_non_nullable
as int,deliveryMinor: null == deliveryMinor ? _self.deliveryMinor : deliveryMinor // ignore: cast_nullable_to_non_nullable
as int,platformFeeMinor: null == platformFeeMinor ? _self.platformFeeMinor : platformFeeMinor // ignore: cast_nullable_to_non_nullable
as int,totalMinor: null == totalMinor ? _self.totalMinor : totalMinor // ignore: cast_nullable_to_non_nullable
as int,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckoutQuoteModel].
extension CheckoutQuoteModelPatterns on CheckoutQuoteModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutQuoteModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutQuoteModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutQuoteModel value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutQuoteModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutQuoteModel value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutQuoteModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool cardPending,  String? deliveryAddress,  String currency,  int subtotalMinor,  int deliveryMinor,  int platformFeeMinor,  int totalMinor,  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutQuoteModel() when $default != null:
return $default(_that.id,_that.cardPending,_that.deliveryAddress,_that.currency,_that.subtotalMinor,_that.deliveryMinor,_that.platformFeeMinor,_that.totalMinor,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool cardPending,  String? deliveryAddress,  String currency,  int subtotalMinor,  int deliveryMinor,  int platformFeeMinor,  int totalMinor,  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _CheckoutQuoteModel():
return $default(_that.id,_that.cardPending,_that.deliveryAddress,_that.currency,_that.subtotalMinor,_that.deliveryMinor,_that.platformFeeMinor,_that.totalMinor,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool cardPending,  String? deliveryAddress,  String currency,  int subtotalMinor,  int deliveryMinor,  int platformFeeMinor,  int totalMinor,  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutQuoteModel() when $default != null:
return $default(_that.id,_that.cardPending,_that.deliveryAddress,_that.currency,_that.subtotalMinor,_that.deliveryMinor,_that.platformFeeMinor,_that.totalMinor,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutQuoteModel extends CheckoutQuoteModel {
  const _CheckoutQuoteModel({required this.id, this.cardPending = false, this.deliveryAddress, required this.currency, required this.subtotalMinor, required this.deliveryMinor, required this.platformFeeMinor, required this.totalMinor, required this.expiresAt}): super._();
  

@override final  String id;
@override@JsonKey() final  bool cardPending;
@override final  String? deliveryAddress;
@override final  String currency;
@override final  int subtotalMinor;
@override final  int deliveryMinor;
@override final  int platformFeeMinor;
@override final  int totalMinor;
@override final  DateTime expiresAt;

/// Create a copy of CheckoutQuoteModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutQuoteModelCopyWith<_CheckoutQuoteModel> get copyWith => __$CheckoutQuoteModelCopyWithImpl<_CheckoutQuoteModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutQuoteModel&&(identical(other.id, id) || other.id == id)&&(identical(other.cardPending, cardPending) || other.cardPending == cardPending)&&(identical(other.deliveryAddress, deliveryAddress) || other.deliveryAddress == deliveryAddress)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.subtotalMinor, subtotalMinor) || other.subtotalMinor == subtotalMinor)&&(identical(other.deliveryMinor, deliveryMinor) || other.deliveryMinor == deliveryMinor)&&(identical(other.platformFeeMinor, platformFeeMinor) || other.platformFeeMinor == platformFeeMinor)&&(identical(other.totalMinor, totalMinor) || other.totalMinor == totalMinor)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,cardPending,deliveryAddress,currency,subtotalMinor,deliveryMinor,platformFeeMinor,totalMinor,expiresAt);
}

@override
String toString() {
    return 'CheckoutQuoteModel(id: $id, cardPending: $cardPending, deliveryAddress: $deliveryAddress, currency: $currency, subtotalMinor: $subtotalMinor, deliveryMinor: $deliveryMinor, platformFeeMinor: $platformFeeMinor, totalMinor: $totalMinor, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$CheckoutQuoteModelCopyWith<$Res> implements $CheckoutQuoteModelCopyWith<$Res> {
  factory _$CheckoutQuoteModelCopyWith(_CheckoutQuoteModel value, $Res Function(_CheckoutQuoteModel) _then) = __$CheckoutQuoteModelCopyWithImpl;
@override @useResult
$Res call({
 String id, bool cardPending, String? deliveryAddress, String currency, int subtotalMinor, int deliveryMinor, int platformFeeMinor, int totalMinor, DateTime expiresAt
});




}
/// @nodoc
class __$CheckoutQuoteModelCopyWithImpl<$Res>
    implements _$CheckoutQuoteModelCopyWith<$Res> {
  __$CheckoutQuoteModelCopyWithImpl(this._self, this._then);

  final _CheckoutQuoteModel _self;
  final $Res Function(_CheckoutQuoteModel) _then;

/// Create a copy of CheckoutQuoteModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cardPending = null,Object? deliveryAddress = freezed,Object? currency = null,Object? subtotalMinor = null,Object? deliveryMinor = null,Object? platformFeeMinor = null,Object? totalMinor = null,Object? expiresAt = null,}) {
  return _then(_CheckoutQuoteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,cardPending: null == cardPending ? _self.cardPending : cardPending // ignore: cast_nullable_to_non_nullable
as bool,deliveryAddress: freezed == deliveryAddress ? _self.deliveryAddress : deliveryAddress // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,subtotalMinor: null == subtotalMinor ? _self.subtotalMinor : subtotalMinor // ignore: cast_nullable_to_non_nullable
as int,deliveryMinor: null == deliveryMinor ? _self.deliveryMinor : deliveryMinor // ignore: cast_nullable_to_non_nullable
as int,platformFeeMinor: null == platformFeeMinor ? _self.platformFeeMinor : platformFeeMinor // ignore: cast_nullable_to_non_nullable
as int,totalMinor: null == totalMinor ? _self.totalMinor : totalMinor // ignore: cast_nullable_to_non_nullable
as int,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
