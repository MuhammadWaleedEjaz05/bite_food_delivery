import 'dart:async';
import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/remember_me_cubit.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/repository/cart_repository.dart';
import 'package:bite_food_delivery/features/categories/bloc/states/categories_state.dart';
import 'package:bite_food_delivery/features/categories/domain/entity/category_entity.dart';
import 'package:bite_food_delivery/features/categories/domain/repository/categories_repository.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/states/restaurants_state.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/features/restaurants/domain/repository/restaurants_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'support/test_doubles.dart';

class FakeCategories implements CategoriesRepository {
  List<CategoryEntity> items = [];
  bool fails = false;
  Completer<List<CategoryEntity>>? pending;
  int calls = 0;
  @override
  Future<Either<Failures, List<CategoryEntity>>> loadCategories() async {
    calls++;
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

class FakeRestaurants implements RestaurantsRepository {
  List<RestaurantEntity> items = [];
  bool fails = false;
  @override
  Future<Either<Failures, List<RestaurantEntity>>> loadRestaurants() async {
    if (fails) return const Left(DatabaseFailure('offline'));
    return Right(items);
  }
}

const category = CategoryEntity(
  categoryID: '1',
  categoryName: 'Burgers',
  categoryImage: '',
);
const restaurant = RestaurantEntity(
  id: '1',
  name: 'Bite Kitchen',
  logoUrl: '',
  description: '',
  address: '',
  rating: 4.8,
  reviewsCount: 80,
  deliveryFee: 100,
  deliveryTime: 25,
  isOpen: true,
  category: 'Burgers',
  isFavorite: false,
);
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'legacy passwords are erased at startup and never saved again',
    () async {
      SharedPreferences.setMockInitialValues({
        'rememberMePassword': 'legacy-secret',
        'rememberMeBool': true,
        'rememberMeEmail': 'old@example.com',
      });
      final prefs = await SharedPreferences.getInstance();
      final storage = StorageHelper(preferences: prefs);
      await storage.init();
      expect(prefs.containsKey('rememberMePassword'), isFalse);
      final cubit = RememberMeCubit(storage);
      addTearDown(cubit.close);
      expect(cubit.state.isRememberMe, isTrue);
      expect(cubit.state.email, 'old@example.com');
      await cubit.load();
      expect(cubit.state.email, 'old@example.com');
      await cubit.toggleRememberMe(true, email: ' new@example.com ');
      expect(prefs.getString('rememberMeEmail'), 'new@example.com');
      expect(prefs.containsKey('rememberMePassword'), isFalse);
      await cubit.toggleRememberMe(false);
      expect(prefs.containsKey('rememberMeEmail'), isFalse);
      expect(cubit.state.isRememberMe, isFalse);
    },
  );
  test('category refresh preserves results on failure and recovers', () async {
    final repository = FakeCategories()..items = [category];
    final cubit = buildTestCategoriesCubit(repository);
    addTearDown(cubit.close);
    await cubit.loadCategories();
    repository.fails = true;
    await cubit.loadCategories();
    final failedState = cubit.state.whenOrNull(
      loaded: (cats, _, failed) => (cats, failed),
    );
    expect(failedState?.$1, [category]);
    expect(failedState?.$2, isTrue);
    repository.fails = false;
    repository.items = [];
    await cubit.loadCategories();
    final recoveredState = cubit.state.whenOrNull(
      loaded: (cats, _, failed) => (cats, failed),
    );
    expect(recoveredState?.$1, isEmpty);
    expect(recoveredState?.$2, isFalse);
  });
  test(
    'duplicate category loads are coalesced and closing during load is safe',
    () async {
      final repository = FakeCategories()
        ..pending = Completer<List<CategoryEntity>>();
      final cubit = buildTestCategoriesCubit(repository);
      final first = cubit.loadCategories();
      await cubit.loadCategories();
      expect(repository.calls, 1);
      await cubit.close();
      repository.pending!.complete([category]);
      await first;
    },
  );
  test('category states compare payloads, not only their runtime types', () {
    expect(
      const CategoriesState.loaded(categories: []),
      isNot(const CategoriesState.loaded(categories: [category])),
    );
  });
  test(
    'restaurant refresh retains content and filters closed restaurants',
    () async {
      final repository = FakeRestaurants()
        ..items = [
          restaurant,
          restaurant.copyWith(id: 'closed', isOpen: false),
        ];
      final cubit = buildTestRestaurantsCubit(repository);
      addTearDown(cubit.close);
      await cubit.loadRestaurants();
      expect(cubit.state.openRestaurants, [restaurant]);
      repository.fails = true;
      await cubit.loadRestaurants();
      expect(
        cubit.state.whenOrNull(
          loaded: (list, _, failed) => (list.length, failed),
        ),
        (2, true),
      );
    },
  );
}

class FakeCartWriter implements CartRepository {
  final List<CartItemEntity> added = [];
  @override
  Stream<Either<Failures, CartEntity?>> watch(String userId) =>
      Stream.value(const Right(null));
  @override
  Future<Either<Failures, Unit>> add({
    required String userId,
    required CartItemEntity item,
  }) async {
    added.add(item);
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
