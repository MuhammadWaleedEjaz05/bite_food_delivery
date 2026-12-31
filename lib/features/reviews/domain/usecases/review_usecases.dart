import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/reviews/domain/entity/rating_and_review_entity.dart';
import 'package:bite_food_delivery/features/reviews/domain/repository/review_repository.dart';
import 'package:dartz/dartz.dart';

class FetchReviewsUsecase extends Usecase<List<RatingAndReviewEntity>, String> {
  final ReviewRepository _repository;
  FetchReviewsUsecase(this._repository);

  @override
  Future<Either<Failures, List<RatingAndReviewEntity>>> call(String userId) =>
      _repository.fetchReviews(userId);
}

class SubmitReviewUsecase
    extends Usecase<RatingAndReviewEntity, RatingAndReviewEntity> {
  final ReviewRepository _repository;
  SubmitReviewUsecase(this._repository);

  @override
  Future<Either<Failures, RatingAndReviewEntity>> call(
    RatingAndReviewEntity review,
  ) => _repository.submitReview(review);
}
