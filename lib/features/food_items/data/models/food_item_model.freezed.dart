// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FoodItemModel {

 String get id; String get name; String get category; String get description;@JsonKey(name: 'RestuarantId') String get restaurantId; double get price;@JsonKey(fromJson: _stringListFromJson) List<String> get images;@JsonKey(fromJson: _stringListFromJson) List<String> get sizes;@JsonKey(fromJson: _stringMapFromJson) Map<String, String> get flavors; bool? get isAvailable; bool? get isPopular; bool? get isFavorite;
/// Create a copy of FoodItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemModelCopyWith<FoodItemModel> get copyWith => _$FoodItemModelCopyWithImpl<FoodItemModel>(this as FoodItemModel, _$identity);

  /// Serializes this FoodItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.restaurantId, _this.restaurantId) || other.restaurantId == _this.restaurantId)&&(identical(other.price, _this.price) || other.price == _this.price)&&const DeepCollectionEquality().equals(other.images, _this.images)&&const DeepCollectionEquality().equals(other.sizes, _this.sizes)&&const DeepCollectionEquality().equals(other.flavors, _this.flavors)&&(identical(other.isAvailable, _this.isAvailable) || other.isAvailable == _this.isAvailable)&&(identical(other.isPopular, _this.isPopular) || other.isPopular == _this.isPopular)&&(identical(other.isFavorite, _this.isFavorite) || other.isFavorite == _this.isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.category,_this.description,_this.restaurantId,_this.price,const DeepCollectionEquality().hash(_this.images),const DeepCollectionEquality().hash(_this.sizes),const DeepCollectionEquality().hash(_this.flavors),_this.isAvailable,_this.isPopular,_this.isFavorite);
}

@override
String toString() {
  final _this = this as FoodItemModel;
  return 'FoodItemModel(id: ${_this.id}, name: ${_this.name}, category: ${_this.category}, description: ${_this.description}, restaurantId: ${_this.restaurantId}, price: ${_this.price}, images: ${_this.images}, sizes: ${_this.sizes}, flavors: ${_this.flavors}, isAvailable: ${_this.isAvailable}, isPopular: ${_this.isPopular}, isFavorite: ${_this.isFavorite})';
}


}

/// @nodoc
abstract mixin class $FoodItemModelCopyWith<$Res>  {
  factory $FoodItemModelCopyWith(FoodItemModel value, $Res Function(FoodItemModel) _then) = _$FoodItemModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String category, String description,@JsonKey(name: 'RestuarantId') String restaurantId, double price,@JsonKey(fromJson: _stringListFromJson) List<String> images,@JsonKey(fromJson: _stringListFromJson) List<String> sizes,@JsonKey(fromJson: _stringMapFromJson) Map<String, String> flavors, bool? isAvailable, bool? isPopular, bool? isFavorite
});




}
/// @nodoc
class _$FoodItemModelCopyWithImpl<$Res>
    implements $FoodItemModelCopyWith<$Res> {
  _$FoodItemModelCopyWithImpl(this._self, this._then);

  final FoodItemModel _self;
  final $Res Function(FoodItemModel) _then;

/// Create a copy of FoodItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = null,Object? description = null,Object? restaurantId = null,Object? price = null,Object? images = null,Object? sizes = null,Object? flavors = null,Object? isAvailable = freezed,Object? isPopular = freezed,Object? isFavorite = freezed,}) {
  return _then(FoodItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>,sizes: null == sizes ? _self.sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<String>,flavors: null == flavors ? _self.flavors : flavors // ignore: cast_nullable_to_non_nullable
as Map<String, String>,isAvailable: freezed == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool?,isPopular: freezed == isPopular ? _self.isPopular : isPopular // ignore: cast_nullable_to_non_nullable
as bool?,isFavorite: freezed == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodItemModel].
extension FoodItemModelPatterns on FoodItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemModel value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String category,  String description, @JsonKey(name: 'RestuarantId')  String restaurantId,  double price, @JsonKey(fromJson: _stringListFromJson)  List<String> images, @JsonKey(fromJson: _stringListFromJson)  List<String> sizes, @JsonKey(fromJson: _stringMapFromJson)  Map<String, String> flavors,  bool? isAvailable,  bool? isPopular,  bool? isFavorite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemModel() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.description,_that.restaurantId,_that.price,_that.images,_that.sizes,_that.flavors,_that.isAvailable,_that.isPopular,_that.isFavorite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String category,  String description, @JsonKey(name: 'RestuarantId')  String restaurantId,  double price, @JsonKey(fromJson: _stringListFromJson)  List<String> images, @JsonKey(fromJson: _stringListFromJson)  List<String> sizes, @JsonKey(fromJson: _stringMapFromJson)  Map<String, String> flavors,  bool? isAvailable,  bool? isPopular,  bool? isFavorite)  $default,) {final _that = this;
switch (_that) {
case _FoodItemModel():
return $default(_that.id,_that.name,_that.category,_that.description,_that.restaurantId,_that.price,_that.images,_that.sizes,_that.flavors,_that.isAvailable,_that.isPopular,_that.isFavorite);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String category,  String description, @JsonKey(name: 'RestuarantId')  String restaurantId,  double price, @JsonKey(fromJson: _stringListFromJson)  List<String> images, @JsonKey(fromJson: _stringListFromJson)  List<String> sizes, @JsonKey(fromJson: _stringMapFromJson)  Map<String, String> flavors,  bool? isAvailable,  bool? isPopular,  bool? isFavorite)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemModel() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.description,_that.restaurantId,_that.price,_that.images,_that.sizes,_that.flavors,_that.isAvailable,_that.isPopular,_that.isFavorite);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodItemModel extends FoodItemModel {
  const _FoodItemModel({required this.id, required this.name, required this.category, required this.description, @JsonKey(name: 'RestuarantId') required this.restaurantId, required this.price, @JsonKey(fromJson: _stringListFromJson)  List<String> images = const <String>[], @JsonKey(fromJson: _stringListFromJson)  List<String> sizes = const <String>[], @JsonKey(fromJson: _stringMapFromJson)  Map<String, String> flavors = const <String, String>{}, this.isAvailable = true, this.isPopular = false, this.isFavorite = false}): _images = images,_sizes = sizes,_flavors = flavors,super._();
  factory _FoodItemModel.fromJson(Map<String, dynamic> json) => _$FoodItemModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String category;
@override final  String description;
@override@JsonKey(name: 'RestuarantId') final  String restaurantId;
@override final  double price;
 final  List<String> _images;
@override@JsonKey(fromJson: _stringListFromJson) List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  List<String> _sizes;
@override@JsonKey(fromJson: _stringListFromJson) List<String> get sizes {
  if (_sizes is EqualUnmodifiableListView) return _sizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sizes);
}

 final  Map<String, String> _flavors;
@override@JsonKey(fromJson: _stringMapFromJson) Map<String, String> get flavors {
  if (_flavors is EqualUnmodifiableMapView) return _flavors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_flavors);
}

@override@JsonKey() final  bool? isAvailable;
@override@JsonKey() final  bool? isPopular;
@override@JsonKey() final  bool? isFavorite;

/// Create a copy of FoodItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemModelCopyWith<_FoodItemModel> get copyWith => __$FoodItemModelCopyWithImpl<_FoodItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.restaurantId, restaurantId) || other.restaurantId == restaurantId)&&(identical(other.price, price) || other.price == price)&&const DeepCollectionEquality().equals(other.images, _images)&&const DeepCollectionEquality().equals(other.sizes, _sizes)&&const DeepCollectionEquality().equals(other.flavors, _flavors)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.isPopular, isPopular) || other.isPopular == isPopular)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,category,description,restaurantId,price,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_sizes),const DeepCollectionEquality().hash(_flavors),isAvailable,isPopular,isFavorite);
}

@override
String toString() {
    return 'FoodItemModel(id: $id, name: $name, category: $category, description: $description, restaurantId: $restaurantId, price: $price, images: $images, sizes: $sizes, flavors: $flavors, isAvailable: $isAvailable, isPopular: $isPopular, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class _$FoodItemModelCopyWith<$Res> implements $FoodItemModelCopyWith<$Res> {
  factory _$FoodItemModelCopyWith(_FoodItemModel value, $Res Function(_FoodItemModel) _then) = __$FoodItemModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String category, String description,@JsonKey(name: 'RestuarantId') String restaurantId, double price,@JsonKey(fromJson: _stringListFromJson) List<String> images,@JsonKey(fromJson: _stringListFromJson) List<String> sizes,@JsonKey(fromJson: _stringMapFromJson) Map<String, String> flavors, bool? isAvailable, bool? isPopular, bool? isFavorite
});




}
/// @nodoc
class __$FoodItemModelCopyWithImpl<$Res>
    implements _$FoodItemModelCopyWith<$Res> {
  __$FoodItemModelCopyWithImpl(this._self, this._then);

  final _FoodItemModel _self;
  final $Res Function(_FoodItemModel) _then;

/// Create a copy of FoodItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = null,Object? description = null,Object? restaurantId = null,Object? price = null,Object? images = null,Object? sizes = null,Object? flavors = null,Object? isAvailable = freezed,Object? isPopular = freezed,Object? isFavorite = freezed,}) {
  return _then(_FoodItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>,sizes: null == sizes ? _self._sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<String>,flavors: null == flavors ? _self._flavors : flavors // ignore: cast_nullable_to_non_nullable
as Map<String, String>,isAvailable: freezed == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool?,isPopular: freezed == isPopular ? _self.isPopular : isPopular // ignore: cast_nullable_to_non_nullable
as bool?,isFavorite: freezed == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
