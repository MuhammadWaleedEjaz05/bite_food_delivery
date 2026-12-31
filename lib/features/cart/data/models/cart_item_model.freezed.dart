// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CartItemModel {

 String get productID;@JsonKey(includeIfNull: false) String? get lineID;@JsonKey(toJson: _productToJson) FoodItemModel get product; int get quantity; String? get selectedSize; String? get selectedFlavor;@JsonKey(includeIfNull: false, fromJson: _optionalStringListFromJson) List<String>? get selectedFlavors;
/// Create a copy of CartItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartItemModelCopyWith<CartItemModel> get copyWith => _$CartItemModelCopyWithImpl<CartItemModel>(this as CartItemModel, _$identity);

  /// Serializes this CartItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CartItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartItemModel&&(identical(other.productID, _this.productID) || other.productID == _this.productID)&&(identical(other.lineID, _this.lineID) || other.lineID == _this.lineID)&&(identical(other.product, _this.product) || other.product == _this.product)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.selectedSize, _this.selectedSize) || other.selectedSize == _this.selectedSize)&&(identical(other.selectedFlavor, _this.selectedFlavor) || other.selectedFlavor == _this.selectedFlavor)&&const DeepCollectionEquality().equals(other.selectedFlavors, _this.selectedFlavors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CartItemModel;
  return Object.hash(runtimeType,_this.productID,_this.lineID,_this.product,_this.quantity,_this.selectedSize,_this.selectedFlavor,const DeepCollectionEquality().hash(_this.selectedFlavors));
}

@override
String toString() {
  final _this = this as CartItemModel;
  return 'CartItemModel(productID: ${_this.productID}, lineID: ${_this.lineID}, product: ${_this.product}, quantity: ${_this.quantity}, selectedSize: ${_this.selectedSize}, selectedFlavor: ${_this.selectedFlavor}, selectedFlavors: ${_this.selectedFlavors})';
}


}

/// @nodoc
abstract mixin class $CartItemModelCopyWith<$Res>  {
  factory $CartItemModelCopyWith(CartItemModel value, $Res Function(CartItemModel) _then) = _$CartItemModelCopyWithImpl;
@useResult
$Res call({
 String productID,@JsonKey(includeIfNull: false) String? lineID,@JsonKey(toJson: _productToJson) FoodItemModel product, int quantity, String? selectedSize, String? selectedFlavor,@JsonKey(includeIfNull: false, fromJson: _optionalStringListFromJson) List<String>? selectedFlavors
});


$FoodItemModelCopyWith<$Res> get product;

}
/// @nodoc
class _$CartItemModelCopyWithImpl<$Res>
    implements $CartItemModelCopyWith<$Res> {
  _$CartItemModelCopyWithImpl(this._self, this._then);

  final CartItemModel _self;
  final $Res Function(CartItemModel) _then;

/// Create a copy of CartItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productID = null,Object? lineID = freezed,Object? product = null,Object? quantity = null,Object? selectedSize = freezed,Object? selectedFlavor = freezed,Object? selectedFlavors = freezed,}) {
  return _then(CartItemModel(
productID: null == productID ? _self.productID : productID // ignore: cast_nullable_to_non_nullable
as String,lineID: freezed == lineID ? _self.lineID : lineID // ignore: cast_nullable_to_non_nullable
as String?,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as FoodItemModel,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,selectedSize: freezed == selectedSize ? _self.selectedSize : selectedSize // ignore: cast_nullable_to_non_nullable
as String?,selectedFlavor: freezed == selectedFlavor ? _self.selectedFlavor : selectedFlavor // ignore: cast_nullable_to_non_nullable
as String?,selectedFlavors: freezed == selectedFlavors ? _self.selectedFlavors : selectedFlavors // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of CartItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodItemModelCopyWith<$Res> get product {
  
  return $FoodItemModelCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [CartItemModel].
extension CartItemModelPatterns on CartItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartItemModel value)  $default,){
final _that = this;
switch (_that) {
case _CartItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _CartItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productID, @JsonKey(includeIfNull: false)  String? lineID, @JsonKey(toJson: _productToJson)  FoodItemModel product,  int quantity,  String? selectedSize,  String? selectedFlavor, @JsonKey(includeIfNull: false, fromJson: _optionalStringListFromJson)  List<String>? selectedFlavors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartItemModel() when $default != null:
return $default(_that.productID,_that.lineID,_that.product,_that.quantity,_that.selectedSize,_that.selectedFlavor,_that.selectedFlavors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productID, @JsonKey(includeIfNull: false)  String? lineID, @JsonKey(toJson: _productToJson)  FoodItemModel product,  int quantity,  String? selectedSize,  String? selectedFlavor, @JsonKey(includeIfNull: false, fromJson: _optionalStringListFromJson)  List<String>? selectedFlavors)  $default,) {final _that = this;
switch (_that) {
case _CartItemModel():
return $default(_that.productID,_that.lineID,_that.product,_that.quantity,_that.selectedSize,_that.selectedFlavor,_that.selectedFlavors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productID, @JsonKey(includeIfNull: false)  String? lineID, @JsonKey(toJson: _productToJson)  FoodItemModel product,  int quantity,  String? selectedSize,  String? selectedFlavor, @JsonKey(includeIfNull: false, fromJson: _optionalStringListFromJson)  List<String>? selectedFlavors)?  $default,) {final _that = this;
switch (_that) {
case _CartItemModel() when $default != null:
return $default(_that.productID,_that.lineID,_that.product,_that.quantity,_that.selectedSize,_that.selectedFlavor,_that.selectedFlavors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CartItemModel extends CartItemModel {
  const _CartItemModel({required this.productID, @JsonKey(includeIfNull: false) this.lineID, @JsonKey(toJson: _productToJson) required this.product, required this.quantity, this.selectedSize, this.selectedFlavor, @JsonKey(includeIfNull: false, fromJson: _optionalStringListFromJson)  List<String>? selectedFlavors}): _selectedFlavors = selectedFlavors,super._();
  factory _CartItemModel.fromJson(Map<String, dynamic> json) => _$CartItemModelFromJson(json);

@override final  String productID;
@override@JsonKey(includeIfNull: false) final  String? lineID;
@override@JsonKey(toJson: _productToJson) final  FoodItemModel product;
@override final  int quantity;
@override final  String? selectedSize;
@override final  String? selectedFlavor;
 final  List<String>? _selectedFlavors;
@override@JsonKey(includeIfNull: false, fromJson: _optionalStringListFromJson) List<String>? get selectedFlavors {
  final value = _selectedFlavors;
  if (value == null) return null;
  if (_selectedFlavors is EqualUnmodifiableListView) return _selectedFlavors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CartItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartItemModelCopyWith<_CartItemModel> get copyWith => __$CartItemModelCopyWithImpl<_CartItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartItemModel&&(identical(other.productID, productID) || other.productID == productID)&&(identical(other.lineID, lineID) || other.lineID == lineID)&&(identical(other.product, product) || other.product == product)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.selectedSize, selectedSize) || other.selectedSize == selectedSize)&&(identical(other.selectedFlavor, selectedFlavor) || other.selectedFlavor == selectedFlavor)&&const DeepCollectionEquality().equals(other.selectedFlavors, _selectedFlavors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productID,lineID,product,quantity,selectedSize,selectedFlavor,const DeepCollectionEquality().hash(_selectedFlavors));
}

@override
String toString() {
    return 'CartItemModel(productID: $productID, lineID: $lineID, product: $product, quantity: $quantity, selectedSize: $selectedSize, selectedFlavor: $selectedFlavor, selectedFlavors: $selectedFlavors)';
}


}

/// @nodoc
abstract mixin class _$CartItemModelCopyWith<$Res> implements $CartItemModelCopyWith<$Res> {
  factory _$CartItemModelCopyWith(_CartItemModel value, $Res Function(_CartItemModel) _then) = __$CartItemModelCopyWithImpl;
@override @useResult
$Res call({
 String productID,@JsonKey(includeIfNull: false) String? lineID,@JsonKey(toJson: _productToJson) FoodItemModel product, int quantity, String? selectedSize, String? selectedFlavor,@JsonKey(includeIfNull: false, fromJson: _optionalStringListFromJson) List<String>? selectedFlavors
});


@override $FoodItemModelCopyWith<$Res> get product;

}
/// @nodoc
class __$CartItemModelCopyWithImpl<$Res>
    implements _$CartItemModelCopyWith<$Res> {
  __$CartItemModelCopyWithImpl(this._self, this._then);

  final _CartItemModel _self;
  final $Res Function(_CartItemModel) _then;

/// Create a copy of CartItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productID = null,Object? lineID = freezed,Object? product = null,Object? quantity = null,Object? selectedSize = freezed,Object? selectedFlavor = freezed,Object? selectedFlavors = freezed,}) {
  return _then(_CartItemModel(
productID: null == productID ? _self.productID : productID // ignore: cast_nullable_to_non_nullable
as String,lineID: freezed == lineID ? _self.lineID : lineID // ignore: cast_nullable_to_non_nullable
as String?,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as FoodItemModel,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,selectedSize: freezed == selectedSize ? _self.selectedSize : selectedSize // ignore: cast_nullable_to_non_nullable
as String?,selectedFlavor: freezed == selectedFlavor ? _self.selectedFlavor : selectedFlavor // ignore: cast_nullable_to_non_nullable
as String?,selectedFlavors: freezed == selectedFlavors ? _self._selectedFlavors : selectedFlavors // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of CartItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodItemModelCopyWith<$Res> get product {
  
  return $FoodItemModelCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

// dart format on
