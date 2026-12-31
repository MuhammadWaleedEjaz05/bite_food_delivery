// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_and_review_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RatingAndReviewModel _$RatingAndReviewModelFromJson(
  Map<String, dynamic> json,
) => _RatingAndReviewModel(
  userId: json['userId'] as String? ?? '',
  orderId: json['orderId'] as String? ?? '',
  restaurantId: json['restaurantId'] as String? ?? '',
  orderRating: (json['orderRating'] as num?)?.toDouble() ?? 0.0,
  restaurantRating: (json['restaurantRating'] as num?)?.toDouble() ?? 0.0,
  reviewText: json['reviewText'] as String? ?? '',
  createdAt: _createdAtFromJson(json['createdAt']),
);

Map<String, dynamic> _$RatingAndReviewModelToJson(
  _RatingAndReviewModel instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'orderId': instance.orderId,
  'restaurantId': instance.restaurantId,
  'orderRating': instance.orderRating,
  'restaurantRating': instance.restaurantRating,
  'reviewText': instance.reviewText,
  'createdAt': ?instance.createdAt?.toIso8601String(),
};
