import 'dart:async';

import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/addresses/domain/repository/address_repository.dart';
import 'package:bite_food_delivery/features/addresses/domain/usecases/address_usecases.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/domain/entity/user_entity.dart';
import 'package:bite_food_delivery/features/authentication/domain/repository/auth_repository.dart';
import 'package:bite_food_delivery/features/authentication/domain/usecases/auth_usecases.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/repository/cart_repository.dart';
import 'package:bite_food_delivery/features/cart/domain/usecases/add_cart_item_usecase.dart';
import 'package:bite_food_delivery/features/cart/domain/usecases/set_cart_item_quantity_usecase.dart';
import 'package:bite_food_delivery/features/cart/domain/usecases/watch_cart_usecase.dart';
import 'package:bite_food_delivery/features/catalog/bloc/cubit/catalog_route_cubit.dart';
import 'package:bite_food_delivery/features/catalog/domain/repository/catalog_repository.dart';
import 'package:bite_food_delivery/features/catalog/domain/usecases/get_catalog_food_usecase.dart';
import 'package:bite_food_delivery/features/catalog/domain/usecases/get_catalog_restaurant_usecase.dart';
import 'package:bite_food_delivery/features/categories/bloc/cubit/categories_cubit.dart';
import 'package:bite_food_delivery/features/categories/domain/repository/categories_repository.dart';
import 'package:bite_food_delivery/features/categories/domain/usecases/get_categories_usecase.dart';
import 'package:bite_food_delivery/features/checkout/bloc/cubit/checkout_cubit.dart';
import 'package:bite_food_delivery/features/checkout/domain/repository/card_payment_gateway.dart';
import 'package:bite_food_delivery/features/checkout/domain/repository/checkout_repository.dart';
import 'package:bite_food_delivery/features/checkout/domain/usecases/get_checkout_quote_usecase.dart';
import 'package:bite_food_delivery/features/checkout/domain/usecases/pay_card_order_usecase.dart';
import 'package:bite_food_delivery/features/checkout/domain/usecases/place_cash_order_usecase.dart';
import 'package:bite_food_delivery/features/discovery/bloc/cubit/discovery_cubit.dart';
import 'package:bite_food_delivery/features/favourites/bloc/cubit/favourite_cubit.dart';
import 'package:bite_food_delivery/features/favourites/domain/repository/favourites_repository.dart';
import 'package:bite_food_delivery/features/favourites/domain/usecases/set_favourite_usecase.dart';
import 'package:bite_food_delivery/features/favourites/domain/usecases/watch_favourites_usecase.dart';
import 'package:bite_food_delivery/features/food_items/bloc/cubit/food_details_cubit.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_detail_arguments.dart';
import 'package:bite_food_delivery/features/food_items/domain/repository/food_repository.dart';
import 'package:bite_food_delivery/features/food_items/domain/usecases/get_food_items_usecase.dart';
import 'package:bite_food_delivery/features/notifications/bloc/cubit/notifications_cubit.dart';
import 'package:bite_food_delivery/features/notifications/domain/entity/notification_entity.dart';
import 'package:bite_food_delivery/features/notifications/domain/repository/notification_repository.dart';
import 'package:bite_food_delivery/features/notifications/domain/usecases/notification_usecases.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/orders/domain/repository/order_repository.dart';
import 'package:bite_food_delivery/features/orders/domain/usecases/order_usecases.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurant_menu_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/domain/entity/restaurant_entity.dart';
import 'package:bite_food_delivery/features/restaurants/domain/repository/restaurants_repository.dart';
import 'package:bite_food_delivery/features/restaurants/domain/usecases/get_restaurants_usecase.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/rating_and_review_cubit.dart';
import 'package:bite_food_delivery/features/reviews/domain/entity/rating_and_review_entity.dart';
import 'package:bite_food_delivery/features/reviews/domain/repository/review_repository.dart';
import 'package:bite_food_delivery/features/reviews/domain/usecases/review_usecases.dart';
import 'package:bite_food_delivery/features/settings/bloc/cubit/settings_cubit.dart';
import 'package:bite_food_delivery/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:bite_food_delivery/features/settings/data/repository/settings_repository_impl.dart';
import 'package:bite_food_delivery/features/settings/domain/usecases/settings_usecases.dart';
import 'package:dartz/dartz.dart';

class StubAuthRepository implements AuthRepository {
  @override
  String? get currentUserId => null;
  @override
  Future<Either<Failures, UserEntity>> login(String e, String p) async =>
      const Left(AuthFailure('stub'));
  @override
  Future<Either<Failures, Unit>> logout() async => const Right(unit);
  @override
  Future<Either<Failures, Unit>> register(UserEntity u) async =>
      const Right(unit);
  @override
  Future<Either<Failures, UserEntity?>> checkAuthStatus() async =>
      const Right(null);
  @override
  Future<Either<Failures, Unit>> resetPassword(String e) async =>
      const Right(unit);
  @override
  Future<Either<Failures, Unit>> confirmResetPassword(
    String c,
    String p,
  ) async => const Right(unit);
  @override
  Future<Either<Failures, UserEntity>> updateProfile(String t, dynamic v) async =>
      const Left(AuthFailure('stub'));
  @override
  Stream<List<AddressEntity>> watchAddresses() => Stream.value(const []);
  @override
  Future<Either<Failures, UserEntity>> deleteAddress(String id) async =>
      const Left(AuthFailure('stub'));
  @override
  Future<Either<Failures, UserEntity>> signInWithGoogle() async =>
      const Left(AuthFailure('stub'));
}

class StubAddressRepository implements AddressRepository {
  @override
  Future<Either<Failures, (List<AddressEntity>, AddressEntity?)>>
  loadAddresses() async => const Right(([], null));
  @override
  Future<Either<Failures, Unit>> selectAddress(AddressEntity a) async =>
      const Right(unit);
  @override
  Future<Either<Failures, Unit>> saveAddress(AddressEntity a) async =>
      const Right(unit);
  @override
  Future<Either<Failures, Unit>> deleteAddress(String id) async =>
      const Right(unit);
}

class StubNotificationRepository implements NotificationRepository {
  @override
  Stream<Either<Failures, List<NotificationEntity>>> watchNotifications(
    String userId,
  ) => Stream.value(const Right([]));
  @override
  Future<Either<Failures, Unit>> addNotification(NotificationEntity n) async =>
      const Right(unit);
  @override
  Future<Either<Failures, Unit>> markAsRead(String id) async =>
      const Right(unit);
  @override
  Future<Either<Failures, Unit>> markAllAsRead(String userId) async =>
      const Right(unit);
  @override
  Future<Either<Failures, Unit>> deleteNotification(String id) async =>
      const Right(unit);
  @override
  Future<bool> areNotificationsEnabled() async => true;
}

class StubOrderRepository implements OrderRepository {
  @override
  String? get currentUserId => null;
  @override
  Stream<Either<Failures, OrderEntity>> watchActiveOrder(String id) =>
      const Stream.empty();
  @override
  Stream<Either<Failures, List<OrderEntity>>> watchOrderHistory(String uid) =>
      Stream.value(const Right([]));
  @override
  Future<Either<Failures, OrderEntity?>> getOrderById(String id) async =>
      const Right(null);
  @override
  Future<Either<Failures, OrderEntity?>> getSavedActiveOrder() async =>
      const Right(null);
  @override
  Future<Either<Failures, Unit>> saveActiveOrder(OrderEntity o) async =>
      const Right(unit);
  @override
  Future<Either<Failures, Unit>> clearSavedActiveOrder() async =>
      const Right(unit);
  @override
  Future<Either<Failures, Unit>> clearOrderHistory(String uid) async =>
      const Right(unit);
  @override
  Future<Either<Failures, OrderEntity>> updateOrderStatus(
    String id,
    OrderStatus s,
  ) async => const Left(DatabaseFailure('stub'));
  @override
  Future<Either<Failures, OrderEntity>> cancelOrder(String id) async =>
      const Left(DatabaseFailure('stub'));
  @override
  Future<Either<Failures, String>> reorderFromHistory(
    String id,
    String uid,
  ) async => const Left(DatabaseFailure('stub'));
}

class StubReviewRepository implements ReviewRepository {
  @override
  String? get currentUserId => null;
  @override
  Future<Either<Failures, List<RatingAndReviewEntity>>> fetchReviews(
    String userId,
  ) async => const Right([]);
  @override
  Future<Either<Failures, RatingAndReviewEntity>> submitReview(
    RatingAndReviewEntity review,
  ) async => Right(review);
}

class StubCartRepository implements CartRepository {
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

UserAuthCubit buildTestUserAuthCubit({
  AuthRepository? repository,
  bool autoCheck = false,
}) {
  final repo = repository ?? StubAuthRepository();
  return UserAuthCubit(
    repository: repo,
    login: LoginUsecase(repo),
    logout: LogoutUsecase(repo),
    register: RegisterUsecase(repo),
    checkAuthStatus: CheckAuthStatusUsecase(repo),
    resetPassword: ResetPasswordUsecase(repo),
    confirmResetPassword: ConfirmResetPasswordUsecase(repo),
    updateProfile: UpdateProfileUsecase(repo),
    deleteAddress: DeleteUserAddressUsecase(repo),
    signInWithGoogle: SignInWithGoogleUsecase(repo),
    autoCheck: autoCheck,
  );
}

AddressCubit buildTestAddressCubit({AddressRepository? repository}) {
  final repo = repository ?? StubAddressRepository();
  return AddressCubit(
    getAddresses: GetAddressesUsecase(repo),
    selectAddress: SelectAddressUsecase(repo),
    saveAddress: SaveAddressUsecase(repo),
    deleteAddress: DeleteAddressUsecase(repo),
  );
}

NotificationsCubit buildTestNotificationsCubit({
  NotificationRepository? repository,
}) {
  final repo = repository ?? StubNotificationRepository();
  return NotificationsCubit(
    watchNotifications: WatchNotificationsUsecase(repo),
    addNotification: AddNotificationUsecase(repo),
    markAsRead: MarkNotificationReadUsecase(repo),
    markAllAsRead: MarkAllNotificationsReadUsecase(repo),
    deleteNotification: DeleteNotificationUsecase(repo),
    repository: repo,
  );
}

OrderCubit buildTestOrderCubit({
  required NotificationsCubit notificationsCubit,
  OrderRepository? repository,
}) {
  final repo = repository ?? StubOrderRepository();
  return OrderCubit(
    notificationsCubit: notificationsCubit,
    repository: repo,
    watchActiveOrder: WatchActiveOrderUsecase(repo),
    watchOrderHistory: WatchOrderHistoryUsecase(repo),
    getOrderById: GetOrderByIdUsecase(repo),
    clearOrderHistory: ClearOrderHistoryUsecase(repo),
    updateOrderStatus: UpdateOrderStatusUsecase(repo),
    cancelOrder: CancelOrderUsecase(repo),
    reorderFromHistory: ReorderFromHistoryUsecase(repo),
  );
}

RatingAndReviewCubit buildTestReviewCubit({ReviewRepository? repository}) {
  final repo = repository ?? StubReviewRepository();
  return RatingAndReviewCubit(
    fetchReviews: FetchReviewsUsecase(repo),
    submitReview: SubmitReviewUsecase(repo),
    currentUserId: () => repo.currentUserId,
  );
}

SettingsCubit buildTestSettingsCubit({StorageHelper? storage}) {
  final repo = SettingsRepositoryImpl(
    SettingsLocalDatasourceImpl(storage ?? StorageHelper()),
  );
  return SettingsCubit(
    getSettings: GetSettingsUsecase(repo),
    updateSettings: UpdateSettingsUsecase(repo),
  );
}

CategoriesCubit buildTestCategoriesCubit(CategoriesRepository repo) =>
    CategoriesCubit(GetCategoriesUsecase(repo));

RestaurantsCubit buildTestRestaurantsCubit(RestaurantsRepository repo) =>
    RestaurantsCubit(GetRestaurantsUsecase(repo));

RestaurantMenuCubit buildTestRestaurantMenuCubit(
  RestaurantEntity restaurant,
  FoodRepository repo,
) => RestaurantMenuCubit(restaurant, GetFoodItemsUsecase(repo));

FoodDetailsCubit buildTestFoodDetailsCubit(
  FoodDetailArguments args,
  CartRepository cartRepo,
  String? Function() userId,
) => FoodDetailsCubit(args, AddCartItemUsecase(cartRepo), userId);

CatalogRouteCubit buildTestCatalogRouteCubit(CatalogRepository repo) =>
    CatalogRouteCubit(
      getRestaurant: GetCatalogRestaurantUsecase(repo),
      getFood: GetCatalogFoodUsecase(repo),
    );

DiscoveryCubit buildTestDiscoveryCubit(
  RestaurantsRepository restaurants,
  FoodRepository foods,
) => DiscoveryCubit(
  getRestaurants: GetRestaurantsUsecase(restaurants),
  getFoodItems: GetFoodItemsUsecase(foods),
);

FavouriteCubit buildTestFavouriteCubit(FavouritesRepository repo) =>
    FavouriteCubit(
      watchFavourites: WatchFavouritesUsecase(repo),
      setFavourite: SetFavouriteUsecase(repo),
    );

CartCubit buildTestCartCubit(CartRepository repo) => CartCubit(
  watchCart: WatchCartUsecase(repo),
  setQuantity: SetCartItemQuantityUsecase(repo),
);

CheckoutCubit buildTestCheckoutCubit(
  CheckoutRepository repo, {
  CardPaymentGateway? cards,
  DateTime Function()? now,
}) => CheckoutCubit(
  getQuote: GetCheckoutQuoteUsecase(repo),
  placeCashOrder: PlaceCashOrderUsecase(repo),
  payCardOrder: cards == null ? null : PayCardOrderUsecase(cards),
  now: now,
);
