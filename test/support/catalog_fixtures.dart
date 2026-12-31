import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/repository/cart_repository.dart';
import 'package:bite_food_delivery/features/favourites/domain/repository/favourites_repository.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_item_entity.dart';
import 'package:bite_food_delivery/features/food_items/domain/repository/food_repository.dart';
import 'package:dartz/dartz.dart';

const dish = FoodItemEntity(
  id: 'dish',
  name: 'Smoky chicken burger',
  category: 'Burgers',
  description: 'Grilled chicken, crisp lettuce and a smoky house sauce.',
  restaurantId: '1',
  price: 525.50,
  images: [],
  sizes: ['Regular', 'Large'],
  flavors: {'Smoky': '', 'Spicy': ''},
);

class MemoryFoodRepository implements FoodRepository {
  List<FoodItemEntity> items = [dish];
  bool fails = false;
  String? requestedRestaurant;
  Completer<List<FoodItemEntity>>? pending;

  @override
  Future<Either<Failures, List<FoodItemEntity>>> loadItems({
    String? restaurantId,
  }) async {
    requestedRestaurant = restaurantId;
    if (pending != null) {
      try {
        return Right(await pending!.future);
      } catch (e) {
        return Left(DatabaseFailure(e.toString()));
      }
    }
    if (fails) return const Left(DatabaseFailure('offline'));
    return Right(items);
  }
}

class RecordingCartWriter implements CartRepository {
  final List<CartItemEntity> items = [];
  bool fails = false;
  Completer<void>? pending;

  @override
  Stream<Either<Failures, CartEntity?>> watch(String userId) =>
      Stream.value(const Right(null));

  @override
  Future<Either<Failures, Unit>> add({
    required String userId,
    required CartItemEntity item,
  }) async {
    items.add(item);
    if (fails) return const Left(DatabaseFailure('offline'));
    if (pending != null) {
      try {
        await pending!.future;
      } catch (e) {
        return Left(DatabaseFailure(e.toString()));
      }
    }
    return const Right(unit);
  }

  @override
  Future<Either<Failures, Unit>> setQuantity({
    required String userId,
    required String cartId,
    required String lineId,
    required int expectedQuantity,
    required int quantity,
  }) async => const Right(unit);
}

class MemoryFavouritesRepository implements FavouritesRepository {
  final Map<String, Set<String>> users = {};

  @override
  Stream<Either<Failures, Set<String>>> watch(String userId) =>
      Stream.value(Right(users[userId] ?? {}));

  @override
  Future<Either<Failures, Unit>> set(
    String userId,
    String key,
    bool selected,
  ) async {
    final keys = users.putIfAbsent(userId, () => {});
    selected ? keys.add(key) : keys.remove(key);
    return const Right(unit);
  }
}

class MemoryCartRepository implements CartRepository {
  @override
  Stream<Either<Failures, CartEntity?>> watch(String userId) =>
      Stream.value(const Right(null));

  @override
  Future<Either<Failures, Unit>> add({
    required String userId,
    required CartItemEntity item,
  }) async => const Right(unit);

  @override
  Future<Either<Failures, Unit>> setQuantity({
    required String userId,
    required String cartId,
    required String lineId,
    required int expectedQuantity,
    required int quantity,
  }) async => const Right(unit);
}
