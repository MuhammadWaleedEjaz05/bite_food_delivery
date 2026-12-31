import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:equatable/equatable.dart';

class FoodDetailArguments extends Equatable {
  const FoodDetailArguments({
    required this.item,
    required this.restaurantName,
    this.restaurantOpen = true,
  });

  final FoodItemEntity item;
  final String restaurantName;
  final bool restaurantOpen;

  @override
  List<Object?> get props => [item, restaurantName, restaurantOpen];
}
