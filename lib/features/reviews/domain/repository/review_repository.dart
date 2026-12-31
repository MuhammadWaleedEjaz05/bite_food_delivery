import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/reviews/domain/entity/rating_and_review_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class ReviewRepository {
  Future<Either<Failures, List<RatingAndReviewEntity>>> fetchReviews(
    String userId,
  );
  Future<Either<Failures, RatingAndReviewEntity>> submitReview(
    RatingAndReviewEntity review,
  );
  String? get currentUserId;
}
