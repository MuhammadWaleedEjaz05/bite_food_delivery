import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/states/rating_and_review_state.dart';
import 'package:bite_food_delivery/features/reviews/domain/entity/rating_and_review_entity.dart';
import 'package:bite_food_delivery/features/reviews/domain/usecases/review_usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RatingAndReviewCubit extends Cubit<RatingAndReviewState> {
  final FetchReviewsUsecase _fetchReviews;
  final SubmitReviewUsecase _submitReview;
  final String? Function() _currentUserId;
  final List<RatingAndReviewEntity> _cachedReviews = [];

  RatingAndReviewCubit({
    required FetchReviewsUsecase fetchReviews,
    required SubmitReviewUsecase submitReview,
    required String? Function() currentUserId,
  }) : _fetchReviews = fetchReviews,
       _submitReview = submitReview,
       _currentUserId = currentUserId,
       super(const RatingAndReviewState.initial());

  List<RatingAndReviewEntity> get cachedReviews =>
      List.unmodifiable(_cachedReviews);

  void init() {
    final userId = _currentUserId();
    if (userId != null && userId.isNotEmpty) {
      fetchReviews(userId);
    }
  }

  Future<String?> submitReviews(
    RatingAndReviewEntity review,
    RestaurantsCubit restaurantCubit,
  ) async {
    emit(const RatingAndReviewState.loading());
    final result = await _submitReview(review);
    if (isClosed) return null;
    return result.fold(
      (failure) {
        emit(RatingAndReviewState.error(failure.message));
        return failure.message;
      },
      (saved) {
        _cachedReviews.removeWhere((r) => r.orderId == saved.orderId);
        _cachedReviews.add(saved);
        restaurantCubit.loadRestaurants();
        emit(RatingAndReviewState.added(saved));
        return null;
      },
    );
  }

  Future<void> fetchReviews(String userId) async {
    emit(const RatingAndReviewState.loading());
    final result = await _fetchReviews(userId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(RatingAndReviewState.error(failure.message)),
      (reviews) {
        _cachedReviews
          ..clear()
          ..addAll(reviews);
        emit(RatingAndReviewState.loaded(List.unmodifiable(_cachedReviews)));
      },
    );
  }
}
