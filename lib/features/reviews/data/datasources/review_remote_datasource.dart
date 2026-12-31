import 'package:bite_food_delivery/features/reviews/data/models/rating_and_review_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract interface class ReviewRemoteDatasource {
  Future<List<RatingAndReviewModel>> fetchReviews(String userId);
  Future<void> submitReview(RatingAndReviewModel review);
  String? get currentUserId;
}

class ReviewRemoteDatasourceImpl implements ReviewRemoteDatasource {
  final FirebaseFirestore _database;
  final FirebaseAuth _auth;

  const ReviewRemoteDatasourceImpl(this._database, this._auth);

  @override
  String? get currentUserId {
    try {
      return _auth.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<RatingAndReviewModel>> fetchReviews(String userId) async {
    final snapshot = await _database
        .collection('ReviewsDB')
        .where('userId', isEqualTo: userId)
        .get();
    return snapshot.docs.map((d) {
      final data = {...d.data()};
      data.putIfAbsent('orderId', () => d.id);
      return RatingAndReviewModel.fromJson(data);
    }).toList();
  }

  @override
  Future<void> submitReview(RatingAndReviewModel review) async {
    if (review.orderId.trim().isEmpty) {
      throw ArgumentError('orderId must not be empty');
    }
    final reviewsRef = _database.collection('ReviewsDB').doc(review.orderId);
    final restaurantRef = _database
        .collection('RestaurantsDB')
        .doc(review.restaurantId);
    await _database.runTransaction((tx) async {
      final existingReviewSnap = await tx.get(reviewsRef);
      final restaurantSnap = await tx.get(restaurantRef);
      tx.set(reviewsRef, review.toJson());
      if (!restaurantSnap.exists) return;
      final data = restaurantSnap.data() ?? const {};
      final currentCount = (data['reviewsCount'] as num?)?.toInt() ?? 0;
      final currentRating = (data['rating'] as num?)?.toDouble() ?? 0.0;
      if (existingReviewSnap.exists && currentCount > 0) {
        final previousRating =
            (existingReviewSnap.data()?['restaurantRating'] as num?)
                ?.toDouble() ??
            0.0;
        final rawTotal =
            (currentRating * currentCount) -
            previousRating +
            review.restaurantRating;
        final adjustedTotal = rawTotal < 0 ? 0.0 : rawTotal;
        tx.update(restaurantRef, {'rating': adjustedTotal / currentCount});
      } else {
        final newRating =
            ((currentRating * currentCount) + review.restaurantRating) /
            (currentCount + 1);
        tx.update(restaurantRef, {
          'rating': newRating,
          'reviewsCount': currentCount + 1,
        });
      }
    });
  }
}
