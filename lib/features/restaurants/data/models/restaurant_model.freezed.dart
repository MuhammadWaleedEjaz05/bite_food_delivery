// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RestaurantModel {

 String get id; String get name; String get logoUrl; String get description; String get address; double get rating; int get reviewsCount; double get deliveryFee; double get deliveryTime; bool get isOpen; String get category; bool get isFavorite;@JsonKey(fromJson: _coordsFromJson, toJson: _coordsToJson) Coordinates get geoLocation;
/// Create a copy of RestaurantModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestaurantModelCopyWith<RestaurantModel> get copyWith => _$RestaurantModelCopyWithImpl<RestaurantModel>(this as RestaurantModel, _$identity);

  /// Serializes this RestaurantModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RestaurantModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RestaurantModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.logoUrl, _this.logoUrl) || other.logoUrl == _this.logoUrl)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.reviewsCount, _this.reviewsCount) || other.reviewsCount == _this.reviewsCount)&&(identical(other.deliveryFee, _this.deliveryFee) || other.deliveryFee == _this.deliveryFee)&&(identical(other.deliveryTime, _this.deliveryTime) || other.deliveryTime == _this.deliveryTime)&&(identical(other.isOpen, _this.isOpen) || other.isOpen == _this.isOpen)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.isFavorite, _this.isFavorite) || other.isFavorite == _this.isFavorite)&&(identical(other.geoLocation, _this.geoLocation) || other.geoLocation == _this.geoLocation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RestaurantModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.logoUrl,_this.description,_this.address,_this.rating,_this.reviewsCount,_this.deliveryFee,_this.deliveryTime,_this.isOpen,_this.category,_this.isFavorite,_this.geoLocation);
}

@override
String toString() {
  final _this = this as RestaurantModel;
  return 'RestaurantModel(id: ${_this.id}, name: ${_this.name}, logoUrl: ${_this.logoUrl}, description: ${_this.description}, address: ${_this.address}, rating: ${_this.rating}, reviewsCount: ${_this.reviewsCount}, deliveryFee: ${_this.deliveryFee}, deliveryTime: ${_this.deliveryTime}, isOpen: ${_this.isOpen}, category: ${_this.category}, isFavorite: ${_this.isFavorite}, geoLocation: ${_this.geoLocation})';
}


}

/// @nodoc
abstract mixin class $RestaurantModelCopyWith<$Res>  {
  factory $RestaurantModelCopyWith(RestaurantModel value, $Res Function(RestaurantModel) _then) = _$RestaurantModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String logoUrl, String description, String address, double rating, int reviewsCount, double deliveryFee, double deliveryTime, bool isOpen, String category, bool isFavorite,@JsonKey(fromJson: _coordsFromJson, toJson: _coordsToJson) Coordinates geoLocation
});




}
/// @nodoc
class _$RestaurantModelCopyWithImpl<$Res>
    implements $RestaurantModelCopyWith<$Res> {
  _$RestaurantModelCopyWithImpl(this._self, this._then);

  final RestaurantModel _self;
  final $Res Function(RestaurantModel) _then;

/// Create a copy of RestaurantModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? logoUrl = null,Object? description = null,Object? address = null,Object? rating = null,Object? reviewsCount = null,Object? deliveryFee = null,Object? deliveryTime = null,Object? isOpen = null,Object? category = null,Object? isFavorite = null,Object? geoLocation = null,}) {
  return _then(RestaurantModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,logoUrl: null == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviewsCount: null == reviewsCount ? _self.reviewsCount : reviewsCount // ignore: cast_nullable_to_non_nullable
as int,deliveryFee: null == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as double,deliveryTime: null == deliveryTime ? _self.deliveryTime : deliveryTime // ignore: cast_nullable_to_non_nullable
as double,isOpen: null == isOpen ? _self.isOpen : isOpen // ignore: cast_nullable_to_non_nullable
as bool,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,geoLocation: null == geoLocation ? _self.geoLocation : geoLocation // ignore: cast_nullable_to_non_nullable
as Coordinates,
  ));
}

}


/// Adds pattern-matching-related methods to [RestaurantModel].
extension RestaurantModelPatterns on RestaurantModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RestaurantModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestaurantModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RestaurantModel value)  $default,){
final _that = this;
switch (_that) {
case _RestaurantModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RestaurantModel value)?  $default,){
final _that = this;
switch (_that) {
case _RestaurantModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String logoUrl,  String description,  String address,  double rating,  int reviewsCount,  double deliveryFee,  double deliveryTime,  bool isOpen,  String category,  bool isFavorite, @JsonKey(fromJson: _coordsFromJson, toJson: _coordsToJson)  Coordinates geoLocation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestaurantModel() when $default != null:
return $default(_that.id,_that.name,_that.logoUrl,_that.description,_that.address,_that.rating,_that.reviewsCount,_that.deliveryFee,_that.deliveryTime,_that.isOpen,_that.category,_that.isFavorite,_that.geoLocation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String logoUrl,  String description,  String address,  double rating,  int reviewsCount,  double deliveryFee,  double deliveryTime,  bool isOpen,  String category,  bool isFavorite, @JsonKey(fromJson: _coordsFromJson, toJson: _coordsToJson)  Coordinates geoLocation)  $default,) {final _that = this;
switch (_that) {
case _RestaurantModel():
return $default(_that.id,_that.name,_that.logoUrl,_that.description,_that.address,_that.rating,_that.reviewsCount,_that.deliveryFee,_that.deliveryTime,_that.isOpen,_that.category,_that.isFavorite,_that.geoLocation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String logoUrl,  String description,  String address,  double rating,  int reviewsCount,  double deliveryFee,  double deliveryTime,  bool isOpen,  String category,  bool isFavorite, @JsonKey(fromJson: _coordsFromJson, toJson: _coordsToJson)  Coordinates geoLocation)?  $default,) {final _that = this;
switch (_that) {
case _RestaurantModel() when $default != null:
return $default(_that.id,_that.name,_that.logoUrl,_that.description,_that.address,_that.rating,_that.reviewsCount,_that.deliveryFee,_that.deliveryTime,_that.isOpen,_that.category,_that.isFavorite,_that.geoLocation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RestaurantModel extends RestaurantModel {
  const _RestaurantModel({required this.id, required this.name, this.logoUrl = '', this.description = '', this.address = '', this.rating = 0.0, this.reviewsCount = 0, this.deliveryFee = 0.0, this.deliveryTime = 0.0, this.isOpen = false, this.category = '', this.isFavorite = false, @JsonKey(fromJson: _coordsFromJson, toJson: _coordsToJson) this.geoLocation = const Coordinates(0, 0)}): super._();
  factory _RestaurantModel.fromJson(Map<String, dynamic> json) => _$RestaurantModelFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String logoUrl;
@override@JsonKey() final  String description;
@override@JsonKey() final  String address;
@override@JsonKey() final  double rating;
@override@JsonKey() final  int reviewsCount;
@override@JsonKey() final  double deliveryFee;
@override@JsonKey() final  double deliveryTime;
@override@JsonKey() final  bool isOpen;
@override@JsonKey() final  String category;
@override@JsonKey() final  bool isFavorite;
@override@JsonKey(fromJson: _coordsFromJson, toJson: _coordsToJson) final  Coordinates geoLocation;

/// Create a copy of RestaurantModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestaurantModelCopyWith<_RestaurantModel> get copyWith => __$RestaurantModelCopyWithImpl<_RestaurantModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RestaurantModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewsCount, reviewsCount) || other.reviewsCount == reviewsCount)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee)&&(identical(other.deliveryTime, deliveryTime) || other.deliveryTime == deliveryTime)&&(identical(other.isOpen, isOpen) || other.isOpen == isOpen)&&(identical(other.category, category) || other.category == category)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.geoLocation, geoLocation) || other.geoLocation == geoLocation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,logoUrl,description,address,rating,reviewsCount,deliveryFee,deliveryTime,isOpen,category,isFavorite,geoLocation);
}

@override
String toString() {
    return 'RestaurantModel(id: $id, name: $name, logoUrl: $logoUrl, description: $description, address: $address, rating: $rating, reviewsCount: $reviewsCount, deliveryFee: $deliveryFee, deliveryTime: $deliveryTime, isOpen: $isOpen, category: $category, isFavorite: $isFavorite, geoLocation: $geoLocation)';
}


}

/// @nodoc
abstract mixin class _$RestaurantModelCopyWith<$Res> implements $RestaurantModelCopyWith<$Res> {
  factory _$RestaurantModelCopyWith(_RestaurantModel value, $Res Function(_RestaurantModel) _then) = __$RestaurantModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String logoUrl, String description, String address, double rating, int reviewsCount, double deliveryFee, double deliveryTime, bool isOpen, String category, bool isFavorite,@JsonKey(fromJson: _coordsFromJson, toJson: _coordsToJson) Coordinates geoLocation
});




}
/// @nodoc
class __$RestaurantModelCopyWithImpl<$Res>
    implements _$RestaurantModelCopyWith<$Res> {
  __$RestaurantModelCopyWithImpl(this._self, this._then);

  final _RestaurantModel _self;
  final $Res Function(_RestaurantModel) _then;

/// Create a copy of RestaurantModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? logoUrl = null,Object? description = null,Object? address = null,Object? rating = null,Object? reviewsCount = null,Object? deliveryFee = null,Object? deliveryTime = null,Object? isOpen = null,Object? category = null,Object? isFavorite = null,Object? geoLocation = null,}) {
  return _then(_RestaurantModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,logoUrl: null == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviewsCount: null == reviewsCount ? _self.reviewsCount : reviewsCount // ignore: cast_nullable_to_non_nullable
as int,deliveryFee: null == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as double,deliveryTime: null == deliveryTime ? _self.deliveryTime : deliveryTime // ignore: cast_nullable_to_non_nullable
as double,isOpen: null == isOpen ? _self.isOpen : isOpen // ignore: cast_nullable_to_non_nullable
as bool,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,geoLocation: null == geoLocation ? _self.geoLocation : geoLocation // ignore: cast_nullable_to_non_nullable
as Coordinates,
  ));
}


}

// dart format on
