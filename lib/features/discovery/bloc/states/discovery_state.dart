import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'discovery_state.freezed.dart';

enum DiscoveryKind { all, restaurants, foods }

enum DiscoverySort { recommended, name, delivery }

@freezed
abstract class DiscoveryState with _$DiscoveryState {
  const DiscoveryState._();

  const factory DiscoveryState({
    @Default(<RestaurantEntity>[]) List<RestaurantEntity> restaurants,
    @Default(<FoodItemEntity>[]) List<FoodItemEntity> foods,
    @Default(false) bool loading,
    @Default(false) bool loaded,
    @Default(false) bool failed,
    @Default('') String query,
    @Default('') String category,
    @Default(DiscoveryKind.all) DiscoveryKind kind,
    @Default(DiscoverySort.recommended) DiscoverySort sort,
    @Default(false) bool openOnly,
    @Default(20) int limit,
    @Default(<String>[]) List<String> recent,
  }) = _DiscoveryState;

  List<String> get categories => ({
    ...restaurants.map((e) => e.category),
    ...foods.map((e) => e.category),
  }.where((e) => e.trim().isNotEmpty).toList()..sort());

  Map<String, RestaurantEntity> get byRestaurant => {
    for (final r in restaurants) r.id: r,
  };

  bool _matches(String value) => query
      .trim()
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .every((word) => value.toLowerCase().contains(word));

  List<RestaurantEntity> restaurantResults({Set<String>? saved}) {
    if (kind == DiscoveryKind.foods) return const [];
    final result = restaurants
        .where(
          (r) =>
              (!openOnly || r.isOpen) &&
              (category.isEmpty || r.category == category) &&
              (saved == null || saved.contains('restaurant:${r.id}')) &&
              _matches('${r.name} ${r.category} ${r.description}'),
        )
        .toList();
    result.sort((a, b) {
      final primary = switch (sort) {
        DiscoverySort.recommended => b.rating.compareTo(a.rating),
        DiscoverySort.delivery => a.deliveryTime.compareTo(b.deliveryTime),
        DiscoverySort.name => a.name.toLowerCase().compareTo(
          b.name.toLowerCase(),
        ),
      };
      return primary == 0 ? a.id.compareTo(b.id) : primary;
    });
    return result;
  }

  List<FoodItemEntity> foodResults({Set<String>? saved}) {
    if (kind == DiscoveryKind.restaurants) return const [];
    final parents = byRestaurant;
    final result = foods.where((f) {
      final parent = parents[f.restaurantId];
      return parent != null &&
          (!openOnly || (parent.isOpen && f.isAvailable != false)) &&
          (category.isEmpty || f.category == category) &&
          (saved == null || saved.contains('foodItem:${f.id}')) &&
          _matches('${f.name} ${f.category} ${f.description} ${parent.name}');
    }).toList();
    result.sort((a, b) {
      final primary = switch (sort) {
        DiscoverySort.recommended => parents[b.restaurantId]!.rating.compareTo(
          parents[a.restaurantId]!.rating,
        ),
        DiscoverySort.delivery =>
          parents[a.restaurantId]!.deliveryTime.compareTo(
            parents[b.restaurantId]!.deliveryTime,
          ),
        DiscoverySort.name => a.name.toLowerCase().compareTo(
          b.name.toLowerCase(),
        ),
      };
      return primary == 0 ? a.id.compareTo(b.id) : primary;
    });
    return result;
  }
}
