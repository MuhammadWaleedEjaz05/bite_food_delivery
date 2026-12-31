part of 'di_imports.dart';

class Di {
  Di._();

  static final sl = GetIt.instance;

  static Future<void> init({
    required FirebaseFirestore database,
    required SharedPreferences preferences,
    FirebaseAuth? auth,
  }) async {
    configure(database: database, preferences: preferences, auth: auth);
    await sl<ThemeCubit>().loadThemeMode();
    await sl<LocaleCubit>().loadLocale();
    await sl<OnboardingCubit>().loadOnboardingStatus();
  }

  static void configure({
    required FirebaseFirestore database,
    required SharedPreferences preferences,
    FirebaseAuth? auth,
  }) {
    final firebaseAuth = auth ?? FirebaseAuth.instance;

    // ============================================================
    // ESSENTIALS
    // ============================================================
    if (!sl.isRegistered<Dio>()) {
      sl.registerSingleton<Dio>(dioOptions);
    }
    if (!sl.isRegistered<StorageHelper>()) {
      sl.registerSingleton<StorageHelper>(
        StorageHelper(preferences: preferences),
      );
    }
    if (!sl.isRegistered<NetworkHelper>()) {
      sl.registerSingleton<NetworkHelper>(
        NetworkHelper(sl<Dio>(), sl<StorageHelper>()),
      );
    }
    if (!sl.isRegistered<FirebaseFirestore>()) {
      sl.registerSingleton<FirebaseFirestore>(database);
    }
    if (!sl.isRegistered<FirebaseAuth>()) {
      sl.registerSingleton<FirebaseAuth>(firebaseAuth);
    }
    if (!sl.isRegistered<GoRouter>()) {
      sl.registerLazySingleton<GoRouter>(
        () => AppRouter.create(
          navigatorKey: CustomFeedbackHelper.navigatorKey,
          signedIn: () => sl<AuthRepository>().currentUserId != null,
        ),
      );
    }

    // ============================================================
    // DATASOURCES
    // ============================================================
    sl.registerLazySingleton<CategoriesRemoteDatasource>(
      () => CategoriesRemoteDatasourceImpl(database),
    );
    sl.registerLazySingleton<RestaurantsRemoteDatasource>(
      () => RestaurantsRemoteDatasourceImpl(database),
    );
    sl.registerLazySingleton<FoodRemoteDatasource>(
      () => FoodRemoteDatasourceImpl(database),
    );
    sl.registerLazySingleton<CatalogRemoteDatasource>(
      () => CatalogRemoteDatasourceImpl(database),
    );
    sl.registerLazySingleton<CartRemoteDatasource>(
      () => CartRemoteDatasourceImpl(database),
    );
    sl.registerLazySingleton<FavouritesRemoteDatasource>(
      () => FavouritesRemoteDatasourceImpl(database),
    );
    sl.registerLazySingleton<CheckoutCartReader>(
      () => CheckoutCartReader(database),
    );
    sl.registerLazySingleton<AddressRemoteDatasource>(
      () => AddressRemoteDatasourceImpl(database, firebaseAuth),
    );
    sl.registerLazySingleton<AddressLocalDatasource>(
      () => AddressLocalDatasourceImpl(sl<StorageHelper>()),
    );
    sl.registerLazySingleton<AuthRemoteDatasource>(
      () => AuthRemoteDatasourceImpl(
        database: database,
        firebaseAuth: firebaseAuth,
      ),
    );
    sl.registerLazySingleton<OrderRemoteDatasource>(
      () => OrderRemoteDatasourceImpl(database, firebaseAuth),
    );
    sl.registerLazySingleton<OrderLocalDatasource>(
      () => OrderLocalDatasourceImpl(sl<StorageHelper>()),
    );
    sl.registerLazySingleton<NotificationRemoteDatasource>(
      () => NotificationRemoteDatasourceImpl(database),
    );
    sl.registerLazySingleton<NotificationLocalDatasource>(
      () => NotificationLocalDatasourceImpl(sl<StorageHelper>()),
    );
    sl.registerLazySingleton<ReviewRemoteDatasource>(
      () => ReviewRemoteDatasourceImpl(database, firebaseAuth),
    );
    sl.registerLazySingleton<AppUpdateRemoteDatasource>(
      () => const AppUpdateRemoteDatasourceImpl(),
    );
    sl.registerLazySingleton<SettingsLocalDatasource>(
      () => SettingsLocalDatasourceImpl(sl<StorageHelper>()),
    );

    // ============================================================
    // REPOSITORIES
    // ============================================================
    sl.registerLazySingleton<CategoriesRepository>(
      () => CategoriesRepositoryImpl(sl<CategoriesRemoteDatasource>()),
    );
    sl.registerLazySingleton<RestaurantsRepository>(
      () => RestaurantsRepositoryImpl(sl<RestaurantsRemoteDatasource>()),
    );
    sl.registerLazySingleton<FoodRepository>(
      () => FoodRepositoryImpl(sl<FoodRemoteDatasource>()),
    );
    sl.registerLazySingleton<CatalogRepository>(
      () => CatalogRepositoryImpl(sl<CatalogRemoteDatasource>()),
    );
    sl.registerLazySingleton<CartRepository>(
      () => CartRepositoryImpl(sl<CartRemoteDatasource>()),
    );
    sl.registerLazySingleton<FavouritesRepository>(
      () => FavouritesRepositoryImpl(sl<FavouritesRemoteDatasource>()),
    );
    sl.registerLazySingleton<CheckoutRepository>(
      () => CheckoutRepositoryImpl(
        database,
        currentUserId: () => sl<AuthRepository>().currentUserId,
        cartReader: sl<CheckoutCartReader>(),
      ),
    );
    sl.registerLazySingleton<CardPaymentGateway>(
      () => StripeCardPaymentGatewayImpl(
        database: database,
        dio: Dio(
          BaseOptions(
            headers: {'Content-Type': 'application/json'},
            responseType: ResponseType.json,
            connectTimeout: const Duration(seconds: 60),
            sendTimeout: const Duration(seconds: 60),
            receiveTimeout: const Duration(seconds: 60),
            transformTimeout: const Duration(seconds: 60),
          ),
        ),
        currentUserId: () => sl<AuthRepository>().currentUserId,
        cartReader: sl<CheckoutCartReader>(),
      ),
    );
    sl.registerLazySingleton<AddressRepository>(
      () => AddressRepositoryImpl(
        sl<AddressRemoteDatasource>(),
        sl<AddressLocalDatasource>(),
      ),
    );
    sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(sl<AuthRemoteDatasource>()),
    );
    sl.registerLazySingleton<OrderRepository>(
      () => OrderRepositoryImpl(
        sl<OrderRemoteDatasource>(),
        sl<OrderLocalDatasource>(),
      ),
    );
    sl.registerLazySingleton<NotificationRepository>(
      () => NotificationRepositoryImpl(
        sl<NotificationRemoteDatasource>(),
        sl<NotificationLocalDatasource>(),
      ),
    );
    sl.registerLazySingleton<ReviewRepository>(
      () => ReviewRepositoryImpl(sl<ReviewRemoteDatasource>()),
    );
    sl.registerLazySingleton<AppUpdateRepository>(
      () => AppUpdateRepositoryImpl(sl<AppUpdateRemoteDatasource>()),
    );
    sl.registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(sl<SettingsLocalDatasource>()),
    );

    // ============================================================
    // USECASES
    // ============================================================
    // Categories, Restaurants, Food Items, Catalog
    sl.registerLazySingleton(
      () => GetCategoriesUsecase(sl<CategoriesRepository>()),
    );
    sl.registerLazySingleton(
      () => GetRestaurantsUsecase(sl<RestaurantsRepository>()),
    );
    sl.registerLazySingleton(() => GetFoodItemsUsecase(sl<FoodRepository>()));
    sl.registerLazySingleton(
      () => GetCatalogRestaurantUsecase(sl<CatalogRepository>()),
    );
    sl.registerLazySingleton(
      () => GetCatalogFoodUsecase(sl<CatalogRepository>()),
    );

    // Cart & Favourites
    sl.registerLazySingleton(() => WatchCartUsecase(sl<CartRepository>()));
    sl.registerLazySingleton(() => AddCartItemUsecase(sl<CartRepository>()));
    sl.registerLazySingleton(
      () => SetCartItemQuantityUsecase(sl<CartRepository>()),
    );
    sl.registerLazySingleton(
      () => WatchFavouritesUsecase(sl<FavouritesRepository>()),
    );
    sl.registerLazySingleton(
      () => SetFavouriteUsecase(sl<FavouritesRepository>()),
    );

    // Checkout
    sl.registerLazySingleton(
      () => GetCheckoutQuoteUsecase(sl<CheckoutRepository>()),
    );
    sl.registerLazySingleton(
      () => PlaceCashOrderUsecase(sl<CheckoutRepository>()),
    );
    sl.registerLazySingleton(
      () => PayCardOrderUsecase(sl<CardPaymentGateway>()),
    );

    // Addresses
    sl.registerLazySingleton(
      () => GetAddressesUsecase(sl<AddressRepository>()),
    );
    sl.registerLazySingleton(
      () => SelectAddressUsecase(sl<AddressRepository>()),
    );
    sl.registerLazySingleton(
      () => SaveAddressUsecase(sl<AddressRepository>()),
    );
    sl.registerLazySingleton(
      () => DeleteAddressUsecase(sl<AddressRepository>()),
    );

    // Authentication
    sl.registerLazySingleton(() => LoginUsecase(sl<AuthRepository>()));
    sl.registerLazySingleton(() => LogoutUsecase(sl<AuthRepository>()));
    sl.registerLazySingleton(() => RegisterUsecase(sl<AuthRepository>()));
    sl.registerLazySingleton(
      () => CheckAuthStatusUsecase(sl<AuthRepository>()),
    );
    sl.registerLazySingleton(() => ResetPasswordUsecase(sl<AuthRepository>()));
    sl.registerLazySingleton(
      () => ConfirmResetPasswordUsecase(sl<AuthRepository>()),
    );
    sl.registerLazySingleton(() => UpdateProfileUsecase(sl<AuthRepository>()));
    sl.registerLazySingleton(
      () => DeleteUserAddressUsecase(sl<AuthRepository>()),
    );
    sl.registerLazySingleton(
      () => SignInWithGoogleUsecase(sl<AuthRepository>()),
    );

    // Orders
    sl.registerLazySingleton(
      () => WatchActiveOrderUsecase(sl<OrderRepository>()),
    );
    sl.registerLazySingleton(
      () => WatchOrderHistoryUsecase(sl<OrderRepository>()),
    );
    sl.registerLazySingleton(() => GetOrderByIdUsecase(sl<OrderRepository>()));
    sl.registerLazySingleton(
      () => ClearOrderHistoryUsecase(sl<OrderRepository>()),
    );
    sl.registerLazySingleton(
      () => UpdateOrderStatusUsecase(sl<OrderRepository>()),
    );
    sl.registerLazySingleton(() => CancelOrderUsecase(sl<OrderRepository>()));
    sl.registerLazySingleton(
      () => ReorderFromHistoryUsecase(sl<OrderRepository>()),
    );

    // Notifications
    sl.registerLazySingleton(
      () => WatchNotificationsUsecase(sl<NotificationRepository>()),
    );
    sl.registerLazySingleton(
      () => AddNotificationUsecase(sl<NotificationRepository>()),
    );
    sl.registerLazySingleton(
      () => MarkNotificationReadUsecase(sl<NotificationRepository>()),
    );
    sl.registerLazySingleton(
      () => MarkAllNotificationsReadUsecase(sl<NotificationRepository>()),
    );
    sl.registerLazySingleton(
      () => DeleteNotificationUsecase(sl<NotificationRepository>()),
    );

    // Reviews
    sl.registerLazySingleton(
      () => FetchReviewsUsecase(sl<ReviewRepository>()),
    );
    sl.registerLazySingleton(
      () => SubmitReviewUsecase(sl<ReviewRepository>()),
    );

    // App Update & Settings
    sl.registerLazySingleton(
      () => CheckAppUpdateUsecase(sl<AppUpdateRepository>()),
    );
    sl.registerLazySingleton(() => GetSettingsUsecase(sl<SettingsRepository>()));
    sl.registerLazySingleton(
      () => UpdateSettingsUsecase(sl<SettingsRepository>()),
    );

    // ============================================================
    // CUBITS
    // ============================================================
    // Core
    if (!sl.isRegistered<ThemeCubit>()) {
      sl.registerSingleton<ThemeCubit>(ThemeCubit(sl<StorageHelper>()));
    }
    if (!sl.isRegistered<LocaleCubit>()) {
      sl.registerSingleton<LocaleCubit>(LocaleCubit(sl<StorageHelper>()));
    }
    if (!sl.isRegistered<OnboardingCubit>()) {
      sl.registerSingleton<OnboardingCubit>(
        OnboardingCubit(sl<StorageHelper>()),
      );
    }

    // Features
    sl.registerFactory(
      () => CategoriesCubit(sl<GetCategoriesUsecase>()),
    );
    sl.registerFactory(
      () => RestaurantsCubit(sl<GetRestaurantsUsecase>()),
    );
    sl.registerFactory(() => FoodItemCubit(sl<GetFoodItemsUsecase>()));
    sl.registerFactoryParam<RestaurantMenuCubit, RestaurantEntity, void>(
      (restaurant, _) =>
          RestaurantMenuCubit(restaurant, sl<GetFoodItemsUsecase>()),
    );
    sl.registerFactoryParam<FoodDetailsCubit, FoodDetailArguments, void>(
      (arguments, _) => FoodDetailsCubit(
        arguments,
        sl<AddCartItemUsecase>(),
        () => sl<AuthRepository>().currentUserId,
      ),
    );
    sl.registerFactory(
      () => CatalogRouteCubit(
        getRestaurant: sl<GetCatalogRestaurantUsecase>(),
        getFood: sl<GetCatalogFoodUsecase>(),
      ),
    );
    sl.registerFactory(
      () => DiscoveryCubit(
        getRestaurants: sl<GetRestaurantsUsecase>(),
        getFoodItems: sl<GetFoodItemsUsecase>(),
      ),
    );
    sl.registerFactory(
      () => FavouriteCubit(
        watchFavourites: sl<WatchFavouritesUsecase>(),
        setFavourite: sl<SetFavouriteUsecase>(),
      )..bindUser(sl<AuthRepository>().currentUserId),
    );
    sl.registerFactory(
      () => CartCubit(
        watchCart: sl<WatchCartUsecase>(),
        setQuantity: sl<SetCartItemQuantityUsecase>(),
      ),
    );
    sl.registerFactory(
      () => CheckoutCubit(
        getQuote: sl<GetCheckoutQuoteUsecase>(),
        placeCashOrder: sl<PlaceCashOrderUsecase>(),
        payCardOrder: sl<PayCardOrderUsecase>(),
      ),
    );
    sl.registerFactory(
      () => AddressCubit(
        getAddresses: sl<GetAddressesUsecase>(),
        selectAddress: sl<SelectAddressUsecase>(),
        saveAddress: sl<SaveAddressUsecase>(),
        deleteAddress: sl<DeleteAddressUsecase>(),
      ),
    );
    sl.registerFactory(() => MapLocationCubit());
    sl.registerFactory(
      () => UserAuthCubit(
        repository: sl<AuthRepository>(),
        login: sl<LoginUsecase>(),
        logout: sl<LogoutUsecase>(),
        register: sl<RegisterUsecase>(),
        checkAuthStatus: sl<CheckAuthStatusUsecase>(),
        resetPassword: sl<ResetPasswordUsecase>(),
        confirmResetPassword: sl<ConfirmResetPasswordUsecase>(),
        updateProfile: sl<UpdateProfileUsecase>(),
        deleteAddress: sl<DeleteUserAddressUsecase>(),
        signInWithGoogle: sl<SignInWithGoogleUsecase>(),
      ),
    );
    sl.registerFactory(() => RememberMeCubit(sl<StorageHelper>()));
    sl.registerFactory(
      () => NotificationsCubit(
        watchNotifications: sl<WatchNotificationsUsecase>(),
        addNotification: sl<AddNotificationUsecase>(),
        markAsRead: sl<MarkNotificationReadUsecase>(),
        markAllAsRead: sl<MarkAllNotificationsReadUsecase>(),
        deleteNotification: sl<DeleteNotificationUsecase>(),
        repository: sl<NotificationRepository>(),
      ),
    );
    sl.registerFactoryParam<OrderCubit, NotificationsCubit, void>(
      (notifications, _) => OrderCubit(
        notificationsCubit: notifications,
        repository: sl<OrderRepository>(),
        watchActiveOrder: sl<WatchActiveOrderUsecase>(),
        watchOrderHistory: sl<WatchOrderHistoryUsecase>(),
        getOrderById: sl<GetOrderByIdUsecase>(),
        clearOrderHistory: sl<ClearOrderHistoryUsecase>(),
        updateOrderStatus: sl<UpdateOrderStatusUsecase>(),
        cancelOrder: sl<CancelOrderUsecase>(),
        reorderFromHistory: sl<ReorderFromHistoryUsecase>(),
      ),
    );
    sl.registerFactory(
      () => RatingAndReviewCubit(
        fetchReviews: sl<FetchReviewsUsecase>(),
        submitReview: sl<SubmitReviewUsecase>(),
        currentUserId: () => sl<ReviewRepository>().currentUserId,
      ),
    );
    sl.registerFactory(
      () => UpdateCheckCubit(sl<CheckAppUpdateUsecase>()),
    );
    sl.registerFactory(() {
      final storage = sl<StorageHelper>();
      final locale = storage.getLocaleSync();
      return SettingsCubit(
        getSettings: sl<GetSettingsUsecase>(),
        updateSettings: sl<UpdateSettingsUsecase>(),
        initialState: SettingsState(
          isDarkMode: storage.getThemeModeSync() == 'dark',
          languageCode: locale.isEmpty ? 'en' : locale,
          areNotificationsEnabled: storage.getNotificationsEnabledSync(),
          themeIndex: storage.getThemeIndexSync(),
        ),
      );
    });
    sl.registerFactory(() => PhoneCallCubit());
  }
}
