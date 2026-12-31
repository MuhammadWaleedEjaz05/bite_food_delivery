import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/rating_and_review_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/states/review_editor_state.dart';
import 'package:bite_food_delivery/features/reviews/domain/entity/rating_and_review_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewEditorCubit extends Cubit<ReviewEditorState> {
  ReviewEditorCubit() : super(const ReviewEditorState());

  void setOrderRating(double rating) {
    emit(state.copyWith(orderRating: rating));
  }

  void setRestaurantRating(double rating) {
    emit(state.copyWith(restaurantRating: rating));
  }

  void setComment(String comment) {
    emit(state.copyWith(comment: comment));
  }

  Future<bool> submit({
    required OrderEntity order,
    required RatingAndReviewCubit reviewsCubit,
    required RestaurantsCubit restaurantsCubit,
  }) async {
    if (!state.isValid || state.isSubmitting) return false;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final review = RatingAndReviewEntity(
      userId: order.userId,
      orderId: order.orderId,
      restaurantId: order.restaurantId,
      orderRating: state.orderRating,
      restaurantRating: state.restaurantRating,
      reviewText: state.comment.trim(),
      createdAt: DateTime.now(),
    );

    try {
      final error = await reviewsCubit.submitReviews(review, restaurantsCubit);
      if (isClosed) return false;
      if (error != null) {
        emit(state.copyWith(isSubmitting: false, errorMessage: error));
        return false;
      }
      emit(state.copyWith(isSubmitting: false, isSuccess: true));
      return true;
    } catch (e) {
      if (isClosed) return false;
      emit(state.copyWith(isSubmitting: false, errorMessage: e.toString()));
      return false;
    }
  }
}
