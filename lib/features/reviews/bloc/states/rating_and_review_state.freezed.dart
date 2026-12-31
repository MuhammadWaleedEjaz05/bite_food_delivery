// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rating_and_review_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RatingAndReviewState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RatingAndReviewState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RatingAndReviewState()';
}


}

/// @nodoc
class $RatingAndReviewStateCopyWith<$Res>  {
$RatingAndReviewStateCopyWith(RatingAndReviewState _, $Res Function(RatingAndReviewState) __);
}


/// Adds pattern-matching-related methods to [RatingAndReviewState].
extension RatingAndReviewStatePatterns on RatingAndReviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _RatingAndReviewInitial value)?  initial,TResult Function( _RatingAndReviewLoading value)?  loading,TResult Function( _RatingAndReviewLoaded value)?  loaded,TResult Function( _RatingAndReviewAdded value)?  added,TResult Function( _RatingAndReviewError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RatingAndReviewInitial() when initial != null:
return initial(_that);case _RatingAndReviewLoading() when loading != null:
return loading(_that);case _RatingAndReviewLoaded() when loaded != null:
return loaded(_that);case _RatingAndReviewAdded() when added != null:
return added(_that);case _RatingAndReviewError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _RatingAndReviewInitial value)  initial,required TResult Function( _RatingAndReviewLoading value)  loading,required TResult Function( _RatingAndReviewLoaded value)  loaded,required TResult Function( _RatingAndReviewAdded value)  added,required TResult Function( _RatingAndReviewError value)  error,}){
final _that = this;
switch (_that) {
case _RatingAndReviewInitial():
return initial(_that);case _RatingAndReviewLoading():
return loading(_that);case _RatingAndReviewLoaded():
return loaded(_that);case _RatingAndReviewAdded():
return added(_that);case _RatingAndReviewError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _RatingAndReviewInitial value)?  initial,TResult? Function( _RatingAndReviewLoading value)?  loading,TResult? Function( _RatingAndReviewLoaded value)?  loaded,TResult? Function( _RatingAndReviewAdded value)?  added,TResult? Function( _RatingAndReviewError value)?  error,}){
final _that = this;
switch (_that) {
case _RatingAndReviewInitial() when initial != null:
return initial(_that);case _RatingAndReviewLoading() when loading != null:
return loading(_that);case _RatingAndReviewLoaded() when loaded != null:
return loaded(_that);case _RatingAndReviewAdded() when added != null:
return added(_that);case _RatingAndReviewError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<RatingAndReviewEntity> reviews)?  loaded,TResult Function( RatingAndReviewEntity review)?  added,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RatingAndReviewInitial() when initial != null:
return initial();case _RatingAndReviewLoading() when loading != null:
return loading();case _RatingAndReviewLoaded() when loaded != null:
return loaded(_that.reviews);case _RatingAndReviewAdded() when added != null:
return added(_that.review);case _RatingAndReviewError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<RatingAndReviewEntity> reviews)  loaded,required TResult Function( RatingAndReviewEntity review)  added,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _RatingAndReviewInitial():
return initial();case _RatingAndReviewLoading():
return loading();case _RatingAndReviewLoaded():
return loaded(_that.reviews);case _RatingAndReviewAdded():
return added(_that.review);case _RatingAndReviewError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<RatingAndReviewEntity> reviews)?  loaded,TResult? Function( RatingAndReviewEntity review)?  added,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _RatingAndReviewInitial() when initial != null:
return initial();case _RatingAndReviewLoading() when loading != null:
return loading();case _RatingAndReviewLoaded() when loaded != null:
return loaded(_that.reviews);case _RatingAndReviewAdded() when added != null:
return added(_that.review);case _RatingAndReviewError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _RatingAndReviewInitial implements RatingAndReviewState {
  const _RatingAndReviewInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RatingAndReviewInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RatingAndReviewState.initial()';
}


}




/// @nodoc


class _RatingAndReviewLoading implements RatingAndReviewState {
  const _RatingAndReviewLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RatingAndReviewLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RatingAndReviewState.loading()';
}


}




/// @nodoc


class _RatingAndReviewLoaded implements RatingAndReviewState {
  const _RatingAndReviewLoaded( List<RatingAndReviewEntity> reviews): _reviews = reviews;
  

 final  List<RatingAndReviewEntity> _reviews;
 List<RatingAndReviewEntity> get reviews {
  if (_reviews is EqualUnmodifiableListView) return _reviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reviews);
}


/// Create a copy of RatingAndReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RatingAndReviewLoadedCopyWith<_RatingAndReviewLoaded> get copyWith => __$RatingAndReviewLoadedCopyWithImpl<_RatingAndReviewLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RatingAndReviewLoaded&&const DeepCollectionEquality().equals(other.reviews, _reviews));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_reviews));
}

@override
String toString() {
    return 'RatingAndReviewState.loaded(reviews: $reviews)';
}


}

/// @nodoc
abstract mixin class _$RatingAndReviewLoadedCopyWith<$Res> implements $RatingAndReviewStateCopyWith<$Res> {
  factory _$RatingAndReviewLoadedCopyWith(_RatingAndReviewLoaded value, $Res Function(_RatingAndReviewLoaded) _then) = __$RatingAndReviewLoadedCopyWithImpl;
@useResult
$Res call({
 List<RatingAndReviewEntity> reviews
});




}
/// @nodoc
class __$RatingAndReviewLoadedCopyWithImpl<$Res>
    implements _$RatingAndReviewLoadedCopyWith<$Res> {
  __$RatingAndReviewLoadedCopyWithImpl(this._self, this._then);

  final _RatingAndReviewLoaded _self;
  final $Res Function(_RatingAndReviewLoaded) _then;

/// Create a copy of RatingAndReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reviews = null,}) {
  return _then(_RatingAndReviewLoaded(
null == reviews ? _self._reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<RatingAndReviewEntity>,
  ));
}


}

/// @nodoc


class _RatingAndReviewAdded implements RatingAndReviewState {
  const _RatingAndReviewAdded(this.review);
  

 final  RatingAndReviewEntity review;

/// Create a copy of RatingAndReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RatingAndReviewAddedCopyWith<_RatingAndReviewAdded> get copyWith => __$RatingAndReviewAddedCopyWithImpl<_RatingAndReviewAdded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RatingAndReviewAdded&&(identical(other.review, review) || other.review == review));
}


@override
int get hashCode {
    return Object.hash(runtimeType,review);
}

@override
String toString() {
    return 'RatingAndReviewState.added(review: $review)';
}


}

/// @nodoc
abstract mixin class _$RatingAndReviewAddedCopyWith<$Res> implements $RatingAndReviewStateCopyWith<$Res> {
  factory _$RatingAndReviewAddedCopyWith(_RatingAndReviewAdded value, $Res Function(_RatingAndReviewAdded) _then) = __$RatingAndReviewAddedCopyWithImpl;
@useResult
$Res call({
 RatingAndReviewEntity review
});




}
/// @nodoc
class __$RatingAndReviewAddedCopyWithImpl<$Res>
    implements _$RatingAndReviewAddedCopyWith<$Res> {
  __$RatingAndReviewAddedCopyWithImpl(this._self, this._then);

  final _RatingAndReviewAdded _self;
  final $Res Function(_RatingAndReviewAdded) _then;

/// Create a copy of RatingAndReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? review = null,}) {
  return _then(_RatingAndReviewAdded(
null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as RatingAndReviewEntity,
  ));
}


}

/// @nodoc


class _RatingAndReviewError implements RatingAndReviewState {
  const _RatingAndReviewError(this.message);
  

 final  String message;

/// Create a copy of RatingAndReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RatingAndReviewErrorCopyWith<_RatingAndReviewError> get copyWith => __$RatingAndReviewErrorCopyWithImpl<_RatingAndReviewError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RatingAndReviewError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'RatingAndReviewState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$RatingAndReviewErrorCopyWith<$Res> implements $RatingAndReviewStateCopyWith<$Res> {
  factory _$RatingAndReviewErrorCopyWith(_RatingAndReviewError value, $Res Function(_RatingAndReviewError) _then) = __$RatingAndReviewErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$RatingAndReviewErrorCopyWithImpl<$Res>
    implements _$RatingAndReviewErrorCopyWith<$Res> {
  __$RatingAndReviewErrorCopyWithImpl(this._self, this._then);

  final _RatingAndReviewError _self;
  final $Res Function(_RatingAndReviewError) _then;

/// Create a copy of RatingAndReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_RatingAndReviewError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
