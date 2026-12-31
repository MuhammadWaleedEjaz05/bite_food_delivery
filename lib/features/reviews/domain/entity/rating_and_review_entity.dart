import 'package:equatable/equatable.dart';

class RatingAndReviewEntity extends Equatable {
  final String userId;
  final String orderId;
  final String restaurantId;
  final double orderRating;
  final double restaurantRating;
  final String reviewText;
  final DateTime? createdAt;

  const RatingAndReviewEntity({
    required this.userId,
    required this.orderId,
    required this.restaurantId,
    required this.orderRating,
    required this.restaurantRating,
    required this.reviewText,
    this.createdAt,
  });

  RatingAndReviewEntity copyWith({
    String? userId,
    String? orderId,
    String? restaurantId,
    double? orderRating,
    double? restaurantRating,
    String? reviewText,
    DateTime? createdAt,
  }) {
    return RatingAndReviewEntity(
      userId: userId ?? this.userId,
      orderId: orderId ?? this.orderId,
      restaurantId: restaurantId ?? this.restaurantId,
      orderRating: orderRating ?? this.orderRating,
      restaurantRating: restaurantRating ?? this.restaurantRating,
      reviewText: reviewText ?? this.reviewText,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    userId,
    orderId,
    restaurantId,
    orderRating,
    restaurantRating,
    reviewText,
    createdAt,
  ];
}
