// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rating_and_review_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RatingAndReviewModel {

 String get userId; String get orderId; String get restaurantId; double get orderRating; double get restaurantRating; String get reviewText;@JsonKey(includeIfNull: false, fromJson: _createdAtFromJson) DateTime? get createdAt;
/// Create a copy of RatingAndReviewModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RatingAndReviewModelCopyWith<RatingAndReviewModel> get copyWith => _$RatingAndReviewModelCopyWithImpl<RatingAndReviewModel>(this as RatingAndReviewModel, _$identity);

  /// Serializes this RatingAndReviewModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RatingAndReviewModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RatingAndReviewModel&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.restaurantId, _this.restaurantId) || other.restaurantId == _this.restaurantId)&&(identical(other.orderRating, _this.orderRating) || other.orderRating == _this.orderRating)&&(identical(other.restaurantRating, _this.restaurantRating) || other.restaurantRating == _this.restaurantRating)&&(identical(other.reviewText, _this.reviewText) || other.reviewText == _this.reviewText)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RatingAndReviewModel;
  return Object.hash(runtimeType,_this.userId,_this.orderId,_this.restaurantId,_this.orderRating,_this.restaurantRating,_this.reviewText,_this.createdAt);
}

@override
String toString() {
  final _this = this as RatingAndReviewModel;
  return 'RatingAndReviewModel(userId: ${_this.userId}, orderId: ${_this.orderId}, restaurantId: ${_this.restaurantId}, orderRating: ${_this.orderRating}, restaurantRating: ${_this.restaurantRating}, reviewText: ${_this.reviewText}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $RatingAndReviewModelCopyWith<$Res>  {
  factory $RatingAndReviewModelCopyWith(RatingAndReviewModel value, $Res Function(RatingAndReviewModel) _then) = _$RatingAndReviewModelCopyWithImpl;
@useResult
$Res call({
 String userId, String orderId, String restaurantId, double orderRating, double restaurantRating, String reviewText,@JsonKey(includeIfNull: false, fromJson: _createdAtFromJson) DateTime? createdAt
});




}
/// @nodoc
class _$RatingAndReviewModelCopyWithImpl<$Res>
    implements $RatingAndReviewModelCopyWith<$Res> {
  _$RatingAndReviewModelCopyWithImpl(this._self, this._then);

  final RatingAndReviewModel _self;
  final $Res Function(RatingAndReviewModel) _then;

/// Create a copy of RatingAndReviewModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? orderId = null,Object? restaurantId = null,Object? orderRating = null,Object? restaurantRating = null,Object? reviewText = null,Object? createdAt = freezed,}) {
  return _then(RatingAndReviewModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,orderRating: null == orderRating ? _self.orderRating : orderRating // ignore: cast_nullable_to_non_nullable
as double,restaurantRating: null == restaurantRating ? _self.restaurantRating : restaurantRating // ignore: cast_nullable_to_non_nullable
as double,reviewText: null == reviewText ? _self.reviewText : reviewText // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RatingAndReviewModel].
extension RatingAndReviewModelPatterns on RatingAndReviewModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RatingAndReviewModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RatingAndReviewModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RatingAndReviewModel value)  $default,){
final _that = this;
switch (_that) {
case _RatingAndReviewModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RatingAndReviewModel value)?  $default,){
final _that = this;
switch (_that) {
case _RatingAndReviewModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String orderId,  String restaurantId,  double orderRating,  double restaurantRating,  String reviewText, @JsonKey(includeIfNull: false, fromJson: _createdAtFromJson)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RatingAndReviewModel() when $default != null:
return $default(_that.userId,_that.orderId,_that.restaurantId,_that.orderRating,_that.restaurantRating,_that.reviewText,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String orderId,  String restaurantId,  double orderRating,  double restaurantRating,  String reviewText, @JsonKey(includeIfNull: false, fromJson: _createdAtFromJson)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _RatingAndReviewModel():
return $default(_that.userId,_that.orderId,_that.restaurantId,_that.orderRating,_that.restaurantRating,_that.reviewText,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String orderId,  String restaurantId,  double orderRating,  double restaurantRating,  String reviewText, @JsonKey(includeIfNull: false, fromJson: _createdAtFromJson)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RatingAndReviewModel() when $default != null:
return $default(_that.userId,_that.orderId,_that.restaurantId,_that.orderRating,_that.restaurantRating,_that.reviewText,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RatingAndReviewModel extends RatingAndReviewModel {
  const _RatingAndReviewModel({this.userId = '', this.orderId = '', this.restaurantId = '', this.orderRating = 0.0, this.restaurantRating = 0.0, this.reviewText = '', @JsonKey(includeIfNull: false, fromJson: _createdAtFromJson) this.createdAt}): super._();
  factory _RatingAndReviewModel.fromJson(Map<String, dynamic> json) => _$RatingAndReviewModelFromJson(json);

@override@JsonKey() final  String userId;
@override@JsonKey() final  String orderId;
@override@JsonKey() final  String restaurantId;
@override@JsonKey() final  double orderRating;
@override@JsonKey() final  double restaurantRating;
@override@JsonKey() final  String reviewText;
@override@JsonKey(includeIfNull: false, fromJson: _createdAtFromJson) final  DateTime? createdAt;

/// Create a copy of RatingAndReviewModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RatingAndReviewModelCopyWith<_RatingAndReviewModel> get copyWith => __$RatingAndReviewModelCopyWithImpl<_RatingAndReviewModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RatingAndReviewModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RatingAndReviewModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.restaurantId, restaurantId) || other.restaurantId == restaurantId)&&(identical(other.orderRating, orderRating) || other.orderRating == orderRating)&&(identical(other.restaurantRating, restaurantRating) || other.restaurantRating == restaurantRating)&&(identical(other.reviewText, reviewText) || other.reviewText == reviewText)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,orderId,restaurantId,orderRating,restaurantRating,reviewText,createdAt);
}

@override
String toString() {
    return 'RatingAndReviewModel(userId: $userId, orderId: $orderId, restaurantId: $restaurantId, orderRating: $orderRating, restaurantRating: $restaurantRating, reviewText: $reviewText, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RatingAndReviewModelCopyWith<$Res> implements $RatingAndReviewModelCopyWith<$Res> {
  factory _$RatingAndReviewModelCopyWith(_RatingAndReviewModel value, $Res Function(_RatingAndReviewModel) _then) = __$RatingAndReviewModelCopyWithImpl;
@override @useResult
$Res call({
 String userId, String orderId, String restaurantId, double orderRating, double restaurantRating, String reviewText,@JsonKey(includeIfNull: false, fromJson: _createdAtFromJson) DateTime? createdAt
});




}
/// @nodoc
class __$RatingAndReviewModelCopyWithImpl<$Res>
    implements _$RatingAndReviewModelCopyWith<$Res> {
  __$RatingAndReviewModelCopyWithImpl(this._self, this._then);

  final _RatingAndReviewModel _self;
  final $Res Function(_RatingAndReviewModel) _then;

/// Create a copy of RatingAndReviewModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? orderId = null,Object? restaurantId = null,Object? orderRating = null,Object? restaurantRating = null,Object? reviewText = null,Object? createdAt = freezed,}) {
  return _then(_RatingAndReviewModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,restaurantId: null == restaurantId ? _self.restaurantId : restaurantId // ignore: cast_nullable_to_non_nullable
as String,orderRating: null == orderRating ? _self.orderRating : orderRating // ignore: cast_nullable_to_non_nullable
as double,restaurantRating: null == restaurantRating ? _self.restaurantRating : restaurantRating // ignore: cast_nullable_to_non_nullable
as double,reviewText: null == reviewText ? _self.reviewText : reviewText // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
