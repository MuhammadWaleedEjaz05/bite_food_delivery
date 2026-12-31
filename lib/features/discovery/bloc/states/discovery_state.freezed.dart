// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discovery_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiscoveryState {

 List<RestaurantEntity> get restaurants; List<FoodItemEntity> get foods; bool get loading; bool get loaded; bool get failed; String get query; String get category; DiscoveryKind get kind; DiscoverySort get sort; bool get openOnly; int get limit; List<String> get recent;
/// Create a copy of DiscoveryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoveryStateCopyWith<DiscoveryState> get copyWith => _$DiscoveryStateCopyWithImpl<DiscoveryState>(this as DiscoveryState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiscoveryState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoveryState&&const DeepCollectionEquality().equals(other.restaurants, _this.restaurants)&&const DeepCollectionEquality().equals(other.foods, _this.foods)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.loaded, _this.loaded) || other.loaded == _this.loaded)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.openOnly, _this.openOnly) || other.openOnly == _this.openOnly)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&const DeepCollectionEquality().equals(other.recent, _this.recent));
}


@override
int get hashCode {
  final _this = this as DiscoveryState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.restaurants),const DeepCollectionEquality().hash(_this.foods),_this.loading,_this.loaded,_this.failed,_this.query,_this.category,_this.kind,_this.sort,_this.openOnly,_this.limit,const DeepCollectionEquality().hash(_this.recent));
}

@override
String toString() {
  final _this = this as DiscoveryState;
  return 'DiscoveryState(restaurants: ${_this.restaurants}, foods: ${_this.foods}, loading: ${_this.loading}, loaded: ${_this.loaded}, failed: ${_this.failed}, query: ${_this.query}, category: ${_this.category}, kind: ${_this.kind}, sort: ${_this.sort}, openOnly: ${_this.openOnly}, limit: ${_this.limit}, recent: ${_this.recent})';
}


}

/// @nodoc
abstract mixin class $DiscoveryStateCopyWith<$Res>  {
  factory $DiscoveryStateCopyWith(DiscoveryState value, $Res Function(DiscoveryState) _then) = _$DiscoveryStateCopyWithImpl;
@useResult
$Res call({
 List<RestaurantEntity> restaurants, List<FoodItemEntity> foods, bool loading, bool loaded, bool failed, String query, String category, DiscoveryKind kind, DiscoverySort sort, bool openOnly, int limit, List<String> recent
});




}
/// @nodoc
class _$DiscoveryStateCopyWithImpl<$Res>
    implements $DiscoveryStateCopyWith<$Res> {
  _$DiscoveryStateCopyWithImpl(this._self, this._then);

  final DiscoveryState _self;
  final $Res Function(DiscoveryState) _then;

/// Create a copy of DiscoveryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? restaurants = null,Object? foods = null,Object? loading = null,Object? loaded = null,Object? failed = null,Object? query = null,Object? category = null,Object? kind = null,Object? sort = null,Object? openOnly = null,Object? limit = null,Object? recent = null,}) {
  return _then(DiscoveryState(
restaurants: null == restaurants ? _self.restaurants : restaurants // ignore: cast_nullable_to_non_nullable
as List<RestaurantEntity>,foods: null == foods ? _self.foods : foods // ignore: cast_nullable_to_non_nullable
as List<FoodItemEntity>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DiscoveryKind,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as DiscoverySort,openOnly: null == openOnly ? _self.openOnly : openOnly // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,recent: null == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [DiscoveryState].
extension DiscoveryStatePatterns on DiscoveryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscoveryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscoveryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscoveryState value)  $default,){
final _that = this;
switch (_that) {
case _DiscoveryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscoveryState value)?  $default,){
final _that = this;
switch (_that) {
case _DiscoveryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<RestaurantEntity> restaurants,  List<FoodItemEntity> foods,  bool loading,  bool loaded,  bool failed,  String query,  String category,  DiscoveryKind kind,  DiscoverySort sort,  bool openOnly,  int limit,  List<String> recent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscoveryState() when $default != null:
return $default(_that.restaurants,_that.foods,_that.loading,_that.loaded,_that.failed,_that.query,_that.category,_that.kind,_that.sort,_that.openOnly,_that.limit,_that.recent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<RestaurantEntity> restaurants,  List<FoodItemEntity> foods,  bool loading,  bool loaded,  bool failed,  String query,  String category,  DiscoveryKind kind,  DiscoverySort sort,  bool openOnly,  int limit,  List<String> recent)  $default,) {final _that = this;
switch (_that) {
case _DiscoveryState():
return $default(_that.restaurants,_that.foods,_that.loading,_that.loaded,_that.failed,_that.query,_that.category,_that.kind,_that.sort,_that.openOnly,_that.limit,_that.recent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<RestaurantEntity> restaurants,  List<FoodItemEntity> foods,  bool loading,  bool loaded,  bool failed,  String query,  String category,  DiscoveryKind kind,  DiscoverySort sort,  bool openOnly,  int limit,  List<String> recent)?  $default,) {final _that = this;
switch (_that) {
case _DiscoveryState() when $default != null:
return $default(_that.restaurants,_that.foods,_that.loading,_that.loaded,_that.failed,_that.query,_that.category,_that.kind,_that.sort,_that.openOnly,_that.limit,_that.recent);case _:
  return null;

}
}

}

/// @nodoc


class _DiscoveryState extends DiscoveryState {
  const _DiscoveryState({ List<RestaurantEntity> restaurants = const <RestaurantEntity>[],  List<FoodItemEntity> foods = const <FoodItemEntity>[], this.loading = false, this.loaded = false, this.failed = false, this.query = '', this.category = '', this.kind = DiscoveryKind.all, this.sort = DiscoverySort.recommended, this.openOnly = false, this.limit = 20,  List<String> recent = const <String>[]}): _restaurants = restaurants,_foods = foods,_recent = recent,super._();
  

 final  List<RestaurantEntity> _restaurants;
@override@JsonKey() List<RestaurantEntity> get restaurants {
  if (_restaurants is EqualUnmodifiableListView) return _restaurants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_restaurants);
}

 final  List<FoodItemEntity> _foods;
@override@JsonKey() List<FoodItemEntity> get foods {
  if (_foods is EqualUnmodifiableListView) return _foods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_foods);
}

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool loaded;
@override@JsonKey() final  bool failed;
@override@JsonKey() final  String query;
@override@JsonKey() final  String category;
@override@JsonKey() final  DiscoveryKind kind;
@override@JsonKey() final  DiscoverySort sort;
@override@JsonKey() final  bool openOnly;
@override@JsonKey() final  int limit;
 final  List<String> _recent;
@override@JsonKey() List<String> get recent {
  if (_recent is EqualUnmodifiableListView) return _recent;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recent);
}


/// Create a copy of DiscoveryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoveryStateCopyWith<_DiscoveryState> get copyWith => __$DiscoveryStateCopyWithImpl<_DiscoveryState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoveryState&&const DeepCollectionEquality().equals(other.restaurants, _restaurants)&&const DeepCollectionEquality().equals(other.foods, _foods)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.loaded, loaded) || other.loaded == loaded)&&(identical(other.failed, failed) || other.failed == failed)&&(identical(other.query, query) || other.query == query)&&(identical(other.category, category) || other.category == category)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.openOnly, openOnly) || other.openOnly == openOnly)&&(identical(other.limit, limit) || other.limit == limit)&&const DeepCollectionEquality().equals(other.recent, _recent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_restaurants),const DeepCollectionEquality().hash(_foods),loading,loaded,failed,query,category,kind,sort,openOnly,limit,const DeepCollectionEquality().hash(_recent));
}

@override
String toString() {
    return 'DiscoveryState(restaurants: $restaurants, foods: $foods, loading: $loading, loaded: $loaded, failed: $failed, query: $query, category: $category, kind: $kind, sort: $sort, openOnly: $openOnly, limit: $limit, recent: $recent)';
}


}

/// @nodoc
abstract mixin class _$DiscoveryStateCopyWith<$Res> implements $DiscoveryStateCopyWith<$Res> {
  factory _$DiscoveryStateCopyWith(_DiscoveryState value, $Res Function(_DiscoveryState) _then) = __$DiscoveryStateCopyWithImpl;
@override @useResult
$Res call({
 List<RestaurantEntity> restaurants, List<FoodItemEntity> foods, bool loading, bool loaded, bool failed, String query, String category, DiscoveryKind kind, DiscoverySort sort, bool openOnly, int limit, List<String> recent
});




}
/// @nodoc
class __$DiscoveryStateCopyWithImpl<$Res>
    implements _$DiscoveryStateCopyWith<$Res> {
  __$DiscoveryStateCopyWithImpl(this._self, this._then);

  final _DiscoveryState _self;
  final $Res Function(_DiscoveryState) _then;

/// Create a copy of DiscoveryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? restaurants = null,Object? foods = null,Object? loading = null,Object? loaded = null,Object? failed = null,Object? query = null,Object? category = null,Object? kind = null,Object? sort = null,Object? openOnly = null,Object? limit = null,Object? recent = null,}) {
  return _then(_DiscoveryState(
restaurants: null == restaurants ? _self._restaurants : restaurants // ignore: cast_nullable_to_non_nullable
as List<RestaurantEntity>,foods: null == foods ? _self._foods : foods // ignore: cast_nullable_to_non_nullable
as List<FoodItemEntity>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DiscoveryKind,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as DiscoverySort,openOnly: null == openOnly ? _self.openOnly : openOnly // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,recent: null == recent ? _self._recent : recent // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
