// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restaurant_menu_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RestaurantMenuState {

 List<FoodItemEntity> get items; String get selectedCategory; bool get loading; bool get failed;
/// Create a copy of RestaurantMenuState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestaurantMenuStateCopyWith<RestaurantMenuState> get copyWith => _$RestaurantMenuStateCopyWithImpl<RestaurantMenuState>(this as RestaurantMenuState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RestaurantMenuState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RestaurantMenuState&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.selectedCategory, _this.selectedCategory) || other.selectedCategory == _this.selectedCategory)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.failed, _this.failed) || other.failed == _this.failed));
}


@override
int get hashCode {
  final _this = this as RestaurantMenuState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.selectedCategory,_this.loading,_this.failed);
}

@override
String toString() {
  final _this = this as RestaurantMenuState;
  return 'RestaurantMenuState(items: ${_this.items}, selectedCategory: ${_this.selectedCategory}, loading: ${_this.loading}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $RestaurantMenuStateCopyWith<$Res>  {
  factory $RestaurantMenuStateCopyWith(RestaurantMenuState value, $Res Function(RestaurantMenuState) _then) = _$RestaurantMenuStateCopyWithImpl;
@useResult
$Res call({
 List<FoodItemEntity> items, String selectedCategory, bool loading, bool failed
});




}
/// @nodoc
class _$RestaurantMenuStateCopyWithImpl<$Res>
    implements $RestaurantMenuStateCopyWith<$Res> {
  _$RestaurantMenuStateCopyWithImpl(this._self, this._then);

  final RestaurantMenuState _self;
  final $Res Function(RestaurantMenuState) _then;

/// Create a copy of RestaurantMenuState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? selectedCategory = null,Object? loading = null,Object? failed = null,}) {
  return _then(RestaurantMenuState(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<FoodItemEntity>,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as String,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RestaurantMenuState].
extension RestaurantMenuStatePatterns on RestaurantMenuState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RestaurantMenuState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestaurantMenuState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RestaurantMenuState value)  $default,){
final _that = this;
switch (_that) {
case _RestaurantMenuState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RestaurantMenuState value)?  $default,){
final _that = this;
switch (_that) {
case _RestaurantMenuState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FoodItemEntity> items,  String selectedCategory,  bool loading,  bool failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestaurantMenuState() when $default != null:
return $default(_that.items,_that.selectedCategory,_that.loading,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FoodItemEntity> items,  String selectedCategory,  bool loading,  bool failed)  $default,) {final _that = this;
switch (_that) {
case _RestaurantMenuState():
return $default(_that.items,_that.selectedCategory,_that.loading,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FoodItemEntity> items,  String selectedCategory,  bool loading,  bool failed)?  $default,) {final _that = this;
switch (_that) {
case _RestaurantMenuState() when $default != null:
return $default(_that.items,_that.selectedCategory,_that.loading,_that.failed);case _:
  return null;

}
}

}

/// @nodoc


class _RestaurantMenuState extends RestaurantMenuState {
  const _RestaurantMenuState({ List<FoodItemEntity> items = const <FoodItemEntity>[], this.selectedCategory = '', this.loading = false, this.failed = false}): _items = items,super._();
  

 final  List<FoodItemEntity> _items;
@override@JsonKey() List<FoodItemEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  String selectedCategory;
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool failed;

/// Create a copy of RestaurantMenuState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestaurantMenuStateCopyWith<_RestaurantMenuState> get copyWith => __$RestaurantMenuStateCopyWithImpl<_RestaurantMenuState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestaurantMenuState&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),selectedCategory,loading,failed);
}

@override
String toString() {
    return 'RestaurantMenuState(items: $items, selectedCategory: $selectedCategory, loading: $loading, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$RestaurantMenuStateCopyWith<$Res> implements $RestaurantMenuStateCopyWith<$Res> {
  factory _$RestaurantMenuStateCopyWith(_RestaurantMenuState value, $Res Function(_RestaurantMenuState) _then) = __$RestaurantMenuStateCopyWithImpl;
@override @useResult
$Res call({
 List<FoodItemEntity> items, String selectedCategory, bool loading, bool failed
});




}
/// @nodoc
class __$RestaurantMenuStateCopyWithImpl<$Res>
    implements _$RestaurantMenuStateCopyWith<$Res> {
  __$RestaurantMenuStateCopyWithImpl(this._self, this._then);

  final _RestaurantMenuState _self;
  final $Res Function(_RestaurantMenuState) _then;

/// Create a copy of RestaurantMenuState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? selectedCategory = null,Object? loading = null,Object? failed = null,}) {
  return _then(_RestaurantMenuState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<FoodItemEntity>,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as String,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
