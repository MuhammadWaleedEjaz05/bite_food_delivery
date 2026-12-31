// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_card_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditCardModel {

@JsonKey(fromJson: _cardTypeFromJson, toJson: _cardTypeToJson) CreditCardType get cardType; String get paymentMethodId; String get customerId; String get last4; String get cardHolderName; String get expiryDate;
/// Create a copy of CreditCardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditCardModelCopyWith<CreditCardModel> get copyWith => _$CreditCardModelCopyWithImpl<CreditCardModel>(this as CreditCardModel, _$identity);

  /// Serializes this CreditCardModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreditCardModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditCardModel&&(identical(other.cardType, _this.cardType) || other.cardType == _this.cardType)&&(identical(other.paymentMethodId, _this.paymentMethodId) || other.paymentMethodId == _this.paymentMethodId)&&(identical(other.customerId, _this.customerId) || other.customerId == _this.customerId)&&(identical(other.last4, _this.last4) || other.last4 == _this.last4)&&(identical(other.cardHolderName, _this.cardHolderName) || other.cardHolderName == _this.cardHolderName)&&(identical(other.expiryDate, _this.expiryDate) || other.expiryDate == _this.expiryDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreditCardModel;
  return Object.hash(runtimeType,_this.cardType,_this.paymentMethodId,_this.customerId,_this.last4,_this.cardHolderName,_this.expiryDate);
}

@override
String toString() {
  final _this = this as CreditCardModel;
  return 'CreditCardModel(cardType: ${_this.cardType}, paymentMethodId: ${_this.paymentMethodId}, customerId: ${_this.customerId}, last4: ${_this.last4}, cardHolderName: ${_this.cardHolderName}, expiryDate: ${_this.expiryDate})';
}


}

/// @nodoc
abstract mixin class $CreditCardModelCopyWith<$Res>  {
  factory $CreditCardModelCopyWith(CreditCardModel value, $Res Function(CreditCardModel) _then) = _$CreditCardModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _cardTypeFromJson, toJson: _cardTypeToJson) CreditCardType cardType, String paymentMethodId, String customerId, String last4, String cardHolderName, String expiryDate
});




}
/// @nodoc
class _$CreditCardModelCopyWithImpl<$Res>
    implements $CreditCardModelCopyWith<$Res> {
  _$CreditCardModelCopyWithImpl(this._self, this._then);

  final CreditCardModel _self;
  final $Res Function(CreditCardModel) _then;

/// Create a copy of CreditCardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cardType = null,Object? paymentMethodId = null,Object? customerId = null,Object? last4 = null,Object? cardHolderName = null,Object? expiryDate = null,}) {
  return _then(CreditCardModel(
cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as CreditCardType,paymentMethodId: null == paymentMethodId ? _self.paymentMethodId : paymentMethodId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,last4: null == last4 ? _self.last4 : last4 // ignore: cast_nullable_to_non_nullable
as String,cardHolderName: null == cardHolderName ? _self.cardHolderName : cardHolderName // ignore: cast_nullable_to_non_nullable
as String,expiryDate: null == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditCardModel].
extension CreditCardModelPatterns on CreditCardModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditCardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditCardModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditCardModel value)  $default,){
final _that = this;
switch (_that) {
case _CreditCardModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditCardModel value)?  $default,){
final _that = this;
switch (_that) {
case _CreditCardModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _cardTypeFromJson, toJson: _cardTypeToJson)  CreditCardType cardType,  String paymentMethodId,  String customerId,  String last4,  String cardHolderName,  String expiryDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditCardModel() when $default != null:
return $default(_that.cardType,_that.paymentMethodId,_that.customerId,_that.last4,_that.cardHolderName,_that.expiryDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _cardTypeFromJson, toJson: _cardTypeToJson)  CreditCardType cardType,  String paymentMethodId,  String customerId,  String last4,  String cardHolderName,  String expiryDate)  $default,) {final _that = this;
switch (_that) {
case _CreditCardModel():
return $default(_that.cardType,_that.paymentMethodId,_that.customerId,_that.last4,_that.cardHolderName,_that.expiryDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _cardTypeFromJson, toJson: _cardTypeToJson)  CreditCardType cardType,  String paymentMethodId,  String customerId,  String last4,  String cardHolderName,  String expiryDate)?  $default,) {final _that = this;
switch (_that) {
case _CreditCardModel() when $default != null:
return $default(_that.cardType,_that.paymentMethodId,_that.customerId,_that.last4,_that.cardHolderName,_that.expiryDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditCardModel extends CreditCardModel {
  const _CreditCardModel({@JsonKey(fromJson: _cardTypeFromJson, toJson: _cardTypeToJson) required this.cardType, this.paymentMethodId = '', this.customerId = '', this.last4 = '', this.cardHolderName = '', this.expiryDate = ''}): super._();
  factory _CreditCardModel.fromJson(Map<String, dynamic> json) => _$CreditCardModelFromJson(json);

@override@JsonKey(fromJson: _cardTypeFromJson, toJson: _cardTypeToJson) final  CreditCardType cardType;
@override@JsonKey() final  String paymentMethodId;
@override@JsonKey() final  String customerId;
@override@JsonKey() final  String last4;
@override@JsonKey() final  String cardHolderName;
@override@JsonKey() final  String expiryDate;

/// Create a copy of CreditCardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditCardModelCopyWith<_CreditCardModel> get copyWith => __$CreditCardModelCopyWithImpl<_CreditCardModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditCardModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditCardModel&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.paymentMethodId, paymentMethodId) || other.paymentMethodId == paymentMethodId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.last4, last4) || other.last4 == last4)&&(identical(other.cardHolderName, cardHolderName) || other.cardHolderName == cardHolderName)&&(identical(other.expiryDate, expiryDate) || other.expiryDate == expiryDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cardType,paymentMethodId,customerId,last4,cardHolderName,expiryDate);
}

@override
String toString() {
    return 'CreditCardModel(cardType: $cardType, paymentMethodId: $paymentMethodId, customerId: $customerId, last4: $last4, cardHolderName: $cardHolderName, expiryDate: $expiryDate)';
}


}

/// @nodoc
abstract mixin class _$CreditCardModelCopyWith<$Res> implements $CreditCardModelCopyWith<$Res> {
  factory _$CreditCardModelCopyWith(_CreditCardModel value, $Res Function(_CreditCardModel) _then) = __$CreditCardModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _cardTypeFromJson, toJson: _cardTypeToJson) CreditCardType cardType, String paymentMethodId, String customerId, String last4, String cardHolderName, String expiryDate
});




}
/// @nodoc
class __$CreditCardModelCopyWithImpl<$Res>
    implements _$CreditCardModelCopyWith<$Res> {
  __$CreditCardModelCopyWithImpl(this._self, this._then);

  final _CreditCardModel _self;
  final $Res Function(_CreditCardModel) _then;

/// Create a copy of CreditCardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cardType = null,Object? paymentMethodId = null,Object? customerId = null,Object? last4 = null,Object? cardHolderName = null,Object? expiryDate = null,}) {
  return _then(_CreditCardModel(
cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as CreditCardType,paymentMethodId: null == paymentMethodId ? _self.paymentMethodId : paymentMethodId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,last4: null == last4 ? _self.last4 : last4 // ignore: cast_nullable_to_non_nullable
as String,cardHolderName: null == cardHolderName ? _self.cardHolderName : cardHolderName // ignore: cast_nullable_to_non_nullable
as String,expiryDate: null == expiryDate ? _self.expiryDate : expiryDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
