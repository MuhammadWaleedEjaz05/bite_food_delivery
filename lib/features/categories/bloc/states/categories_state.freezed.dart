// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'categories_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoriesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoriesState()';
}


}

/// @nodoc
class $CategoriesStateCopyWith<$Res>  {
$CategoriesStateCopyWith(CategoriesState _, $Res Function(CategoriesState) __);
}


/// Adds pattern-matching-related methods to [CategoriesState].
extension CategoriesStatePatterns on CategoriesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CategoriesInitial value)?  initial,TResult Function( _CategoriesLoading value)?  loading,TResult Function( _CategoriesLoaded value)?  loaded,TResult Function( _CategoriesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoriesInitial() when initial != null:
return initial(_that);case _CategoriesLoading() when loading != null:
return loading(_that);case _CategoriesLoaded() when loaded != null:
return loaded(_that);case _CategoriesError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CategoriesInitial value)  initial,required TResult Function( _CategoriesLoading value)  loading,required TResult Function( _CategoriesLoaded value)  loaded,required TResult Function( _CategoriesError value)  error,}){
final _that = this;
switch (_that) {
case _CategoriesInitial():
return initial(_that);case _CategoriesLoading():
return loading(_that);case _CategoriesLoaded():
return loaded(_that);case _CategoriesError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CategoriesInitial value)?  initial,TResult? Function( _CategoriesLoading value)?  loading,TResult? Function( _CategoriesLoaded value)?  loaded,TResult? Function( _CategoriesError value)?  error,}){
final _that = this;
switch (_that) {
case _CategoriesInitial() when initial != null:
return initial(_that);case _CategoriesLoading() when loading != null:
return loading(_that);case _CategoriesLoaded() when loaded != null:
return loaded(_that);case _CategoriesError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<CategoryEntity> categories,  bool refreshing,  bool refreshFailed)?  loaded,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoriesInitial() when initial != null:
return initial();case _CategoriesLoading() when loading != null:
return loading();case _CategoriesLoaded() when loaded != null:
return loaded(_that.categories,_that.refreshing,_that.refreshFailed);case _CategoriesError() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<CategoryEntity> categories,  bool refreshing,  bool refreshFailed)  loaded,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case _CategoriesInitial():
return initial();case _CategoriesLoading():
return loading();case _CategoriesLoaded():
return loaded(_that.categories,_that.refreshing,_that.refreshFailed);case _CategoriesError():
return error(_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<CategoryEntity> categories,  bool refreshing,  bool refreshFailed)?  loaded,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case _CategoriesInitial() when initial != null:
return initial();case _CategoriesLoading() when loading != null:
return loading();case _CategoriesLoaded() when loaded != null:
return loaded(_that.categories,_that.refreshing,_that.refreshFailed);case _CategoriesError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _CategoriesInitial implements CategoriesState {
  const _CategoriesInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoriesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoriesState.initial()';
}


}




/// @nodoc


class _CategoriesLoading implements CategoriesState {
  const _CategoriesLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoriesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoriesState.loading()';
}


}




/// @nodoc


class _CategoriesLoaded implements CategoriesState {
  const _CategoriesLoaded({required  List<CategoryEntity> categories, this.refreshing = false, this.refreshFailed = false}): _categories = categories;
  

 final  List<CategoryEntity> _categories;
 List<CategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@JsonKey() final  bool refreshing;
@JsonKey() final  bool refreshFailed;

/// Create a copy of CategoriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoriesLoadedCopyWith<_CategoriesLoaded> get copyWith => __$CategoriesLoadedCopyWithImpl<_CategoriesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoriesLoaded&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.refreshFailed, refreshFailed) || other.refreshFailed == refreshFailed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories),refreshing,refreshFailed);
}

@override
String toString() {
    return 'CategoriesState.loaded(categories: $categories, refreshing: $refreshing, refreshFailed: $refreshFailed)';
}


}

/// @nodoc
abstract mixin class _$CategoriesLoadedCopyWith<$Res> implements $CategoriesStateCopyWith<$Res> {
  factory _$CategoriesLoadedCopyWith(_CategoriesLoaded value, $Res Function(_CategoriesLoaded) _then) = __$CategoriesLoadedCopyWithImpl;
@useResult
$Res call({
 List<CategoryEntity> categories, bool refreshing, bool refreshFailed
});




}
/// @nodoc
class __$CategoriesLoadedCopyWithImpl<$Res>
    implements _$CategoriesLoadedCopyWith<$Res> {
  __$CategoriesLoadedCopyWithImpl(this._self, this._then);

  final _CategoriesLoaded _self;
  final $Res Function(_CategoriesLoaded) _then;

/// Create a copy of CategoriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categories = null,Object? refreshing = null,Object? refreshFailed = null,}) {
  return _then(_CategoriesLoaded(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,refreshFailed: null == refreshFailed ? _self.refreshFailed : refreshFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _CategoriesError implements CategoriesState {
  const _CategoriesError({required this.error});
  

 final  String error;

/// Create a copy of CategoriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoriesErrorCopyWith<_CategoriesError> get copyWith => __$CategoriesErrorCopyWithImpl<_CategoriesError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoriesError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'CategoriesState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class _$CategoriesErrorCopyWith<$Res> implements $CategoriesStateCopyWith<$Res> {
  factory _$CategoriesErrorCopyWith(_CategoriesError value, $Res Function(_CategoriesError) _then) = __$CategoriesErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class __$CategoriesErrorCopyWithImpl<$Res>
    implements _$CategoriesErrorCopyWith<$Res> {
  __$CategoriesErrorCopyWithImpl(this._self, this._then);

  final _CategoriesError _self;
  final $Res Function(_CategoriesError) _then;

/// Create a copy of CategoriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(_CategoriesError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
