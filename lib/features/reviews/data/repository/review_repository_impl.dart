import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/reviews/data/datasources/review_remote_datasource.dart';
import 'package:bite_food_delivery/features/reviews/data/models/rating_and_review_model.dart';
import 'package:bite_food_delivery/features/reviews/domain/entity/rating_and_review_entity.dart';
import 'package:bite_food_delivery/features/reviews/domain/repository/review_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewRemoteDatasource _remoteDatasource;

  const ReviewRepositoryImpl(this._remoteDatasource);

  @override
  String? get currentUserId => _remoteDatasource.currentUserId;

  @override
  Future<Either<Failures, List<RatingAndReviewEntity>>> fetchReviews(
    String userId,
  ) async {
    try {
      final models = await _remoteDatasource.fetchReviews(userId);
      return Right(models.map((m) => m.toEntity()).toList());
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'Failed to fetch reviews'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, RatingAndReviewEntity>> submitReview(
    RatingAndReviewEntity review,
  ) async {
    try {
      await _remoteDatasource.submitReview(
        RatingAndReviewModel.fromEntity(review),
      );
      return Right(review);
    } on FirebaseException catch (e) {
      return Left(DatabaseFailure(e.message ?? 'Failed to submit review'));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
