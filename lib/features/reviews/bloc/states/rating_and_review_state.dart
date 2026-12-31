import 'package:bite_food_delivery/features/reviews/domain/entity/rating_and_review_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rating_and_review_state.freezed.dart';

@freezed
abstract class RatingAndReviewState with _$RatingAndReviewState {
  const factory RatingAndReviewState.initial() = _RatingAndReviewInitial;
  const factory RatingAndReviewState.loading() = _RatingAndReviewLoading;
  const factory RatingAndReviewState.loaded(
    List<RatingAndReviewEntity> reviews,
  ) = _RatingAndReviewLoaded;
  const factory RatingAndReviewState.added(RatingAndReviewEntity review) =
      _RatingAndReviewAdded;
  const factory RatingAndReviewState.error(String message) =
      _RatingAndReviewError;
}
