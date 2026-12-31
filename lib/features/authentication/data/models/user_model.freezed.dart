// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {

 String? get id; String get fullName; String get email;@JsonKey(includeFromJson: false, includeToJson: false) String? get password; String? get phoneNumber; String? get photoUrl; String? get bio;@JsonKey(fromJson: _addressesFromJson, toJson: _addressesToJson) List<AddressModel>? get addresses;@JsonKey(fromJson: _cardsFromJson, toJson: _cardsToJson) List<CreditCardModel>? get creditCards;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&const DeepCollectionEquality().equals(other.addresses, _this.addresses)&&const DeepCollectionEquality().equals(other.creditCards, _this.creditCards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserModel;
  return Object.hash(runtimeType,_this.id,_this.fullName,_this.email,_this.password,_this.phoneNumber,_this.photoUrl,_this.bio,const DeepCollectionEquality().hash(_this.addresses),const DeepCollectionEquality().hash(_this.creditCards));
}

@override
String toString() {
  final _this = this as UserModel;
  return 'UserModel(id: ${_this.id}, fullName: ${_this.fullName}, email: ${_this.email}, password: ${_this.password}, phoneNumber: ${_this.phoneNumber}, photoUrl: ${_this.photoUrl}, bio: ${_this.bio}, addresses: ${_this.addresses}, creditCards: ${_this.creditCards})';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
 String? id, String fullName, String email,@JsonKey(includeFromJson: false, includeToJson: false) String? password, String? phoneNumber, String? photoUrl, String? bio,@JsonKey(fromJson: _addressesFromJson, toJson: _addressesToJson) List<AddressModel>? addresses,@JsonKey(fromJson: _cardsFromJson, toJson: _cardsToJson) List<CreditCardModel>? creditCards
});




}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? fullName = null,Object? email = null,Object? password = freezed,Object? phoneNumber = freezed,Object? photoUrl = freezed,Object? bio = freezed,Object? addresses = freezed,Object? creditCards = freezed,}) {
  return _then(UserModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,addresses: freezed == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<AddressModel>?,creditCards: freezed == creditCards ? _self.creditCards : creditCards // ignore: cast_nullable_to_non_nullable
as List<CreditCardModel>?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String fullName,  String email, @JsonKey(includeFromJson: false, includeToJson: false)  String? password,  String? phoneNumber,  String? photoUrl,  String? bio, @JsonKey(fromJson: _addressesFromJson, toJson: _addressesToJson)  List<AddressModel>? addresses, @JsonKey(fromJson: _cardsFromJson, toJson: _cardsToJson)  List<CreditCardModel>? creditCards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.fullName,_that.email,_that.password,_that.phoneNumber,_that.photoUrl,_that.bio,_that.addresses,_that.creditCards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String fullName,  String email, @JsonKey(includeFromJson: false, includeToJson: false)  String? password,  String? phoneNumber,  String? photoUrl,  String? bio, @JsonKey(fromJson: _addressesFromJson, toJson: _addressesToJson)  List<AddressModel>? addresses, @JsonKey(fromJson: _cardsFromJson, toJson: _cardsToJson)  List<CreditCardModel>? creditCards)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.id,_that.fullName,_that.email,_that.password,_that.phoneNumber,_that.photoUrl,_that.bio,_that.addresses,_that.creditCards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String fullName,  String email, @JsonKey(includeFromJson: false, includeToJson: false)  String? password,  String? phoneNumber,  String? photoUrl,  String? bio, @JsonKey(fromJson: _addressesFromJson, toJson: _addressesToJson)  List<AddressModel>? addresses, @JsonKey(fromJson: _cardsFromJson, toJson: _cardsToJson)  List<CreditCardModel>? creditCards)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.fullName,_that.email,_that.password,_that.phoneNumber,_that.photoUrl,_that.bio,_that.addresses,_that.creditCards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel extends UserModel {
  const _UserModel({this.id, this.fullName = '', this.email = '', @JsonKey(includeFromJson: false, includeToJson: false) this.password, this.phoneNumber, this.photoUrl, this.bio, @JsonKey(fromJson: _addressesFromJson, toJson: _addressesToJson)  List<AddressModel>? addresses, @JsonKey(fromJson: _cardsFromJson, toJson: _cardsToJson)  List<CreditCardModel>? creditCards}): _addresses = addresses,_creditCards = creditCards,super._();
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override final  String? id;
@override@JsonKey() final  String fullName;
@override@JsonKey() final  String email;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? password;
@override final  String? phoneNumber;
@override final  String? photoUrl;
@override final  String? bio;
 final  List<AddressModel>? _addresses;
@override@JsonKey(fromJson: _addressesFromJson, toJson: _addressesToJson) List<AddressModel>? get addresses {
  final value = _addresses;
  if (value == null) return null;
  if (_addresses is EqualUnmodifiableListView) return _addresses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<CreditCardModel>? _creditCards;
@override@JsonKey(fromJson: _cardsFromJson, toJson: _cardsToJson) List<CreditCardModel>? get creditCards {
  final value = _creditCards;
  if (value == null) return null;
  if (_creditCards is EqualUnmodifiableListView) return _creditCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.bio, bio) || other.bio == bio)&&const DeepCollectionEquality().equals(other.addresses, _addresses)&&const DeepCollectionEquality().equals(other.creditCards, _creditCards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName,email,password,phoneNumber,photoUrl,bio,const DeepCollectionEquality().hash(_addresses),const DeepCollectionEquality().hash(_creditCards));
}

@override
String toString() {
    return 'UserModel(id: $id, fullName: $fullName, email: $email, password: $password, phoneNumber: $phoneNumber, photoUrl: $photoUrl, bio: $bio, addresses: $addresses, creditCards: $creditCards)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
 String? id, String fullName, String email,@JsonKey(includeFromJson: false, includeToJson: false) String? password, String? phoneNumber, String? photoUrl, String? bio,@JsonKey(fromJson: _addressesFromJson, toJson: _addressesToJson) List<AddressModel>? addresses,@JsonKey(fromJson: _cardsFromJson, toJson: _cardsToJson) List<CreditCardModel>? creditCards
});




}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? fullName = null,Object? email = null,Object? password = freezed,Object? phoneNumber = freezed,Object? photoUrl = freezed,Object? bio = freezed,Object? addresses = freezed,Object? creditCards = freezed,}) {
  return _then(_UserModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,addresses: freezed == addresses ? _self._addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<AddressModel>?,creditCards: freezed == creditCards ? _self._creditCards : creditCards // ignore: cast_nullable_to_non_nullable
as List<CreditCardModel>?,
  ));
}


}

// dart format on
