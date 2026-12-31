import 'package:bite_food_delivery/features/reviews/domain/entity/rating_and_review_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rating_and_review_model.freezed.dart';
part 'rating_and_review_model.g.dart';

DateTime? _createdAtFromJson(Object? value) => switch (value) {
  Timestamp t => t.toDate(),
  DateTime d => d,
  String s => DateTime.tryParse(s),
  _ => null,
};

@freezed
abstract class RatingAndReviewModel with _$RatingAndReviewModel {
  const RatingAndReviewModel._();

  const factory RatingAndReviewModel({
    @Default('') String userId,
    @Default('') String orderId,
    @Default('') String restaurantId,
    @Default(0.0) double orderRating,
    @Default(0.0) double restaurantRating,
    @Default('') String reviewText,
    @JsonKey(includeIfNull: false, fromJson: _createdAtFromJson)
    DateTime? createdAt,
  }) = _RatingAndReviewModel;

  factory RatingAndReviewModel.fromJson(Map<String, dynamic> json) =>
      _$RatingAndReviewModelFromJson(json);

  factory RatingAndReviewModel.fromEntity(RatingAndReviewEntity entity) =>
      RatingAndReviewModel(
        userId: entity.userId,
        orderId: entity.orderId,
        restaurantId: entity.restaurantId,
        orderRating: entity.orderRating,
        restaurantRating: entity.restaurantRating,
        reviewText: entity.reviewText,
        createdAt: entity.createdAt,
      );

  RatingAndReviewEntity toEntity() => RatingAndReviewEntity(
    userId: userId,
    orderId: orderId,
    restaurantId: restaurantId,
    orderRating: orderRating,
    restaurantRating: restaurantRating,
    reviewText: reviewText,
    createdAt: createdAt,
  );
}
