import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/core/bloc/cubit/locale_cubit.dart';
import 'package:bite_food_delivery/core/bloc/cubit/onboarding_cubit.dart';
import 'package:bite_food_delivery/core/bloc/cubit/theme_cubit.dart';
import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/core/helpers/custom_feedback_helper.dart';
import 'package:bite_food_delivery/core/services/firebase/fcm_initialize.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/map_location_cubit.dart';
import 'package:bite_food_delivery/features/app_update/bloc/cubit/update_check_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/domain/repository/auth_repository.dart';
import 'package:bite_food_delivery/features/cart/bloc/cubit/cart_cubit.dart';
import 'package:bite_food_delivery/features/categories/bloc/cubit/categories_cubit.dart';
import 'package:bite_food_delivery/features/favourites/bloc/cubit/favourite_cubit.dart';
import 'package:bite_food_delivery/features/food_items/bloc/cubit/food_item_cubit.dart';
import 'package:bite_food_delivery/features/notifications/bloc/cubit/notifications_cubit.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/settings/bloc/cubit/settings_cubit.dart';
import 'package:bite_food_delivery/features/settings/bloc/states/settings_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  String? _activeUserId;

  @override
  void initState() {
    super.initState();
    _activeUserId = Di.sl<AuthRepository>().currentUserId;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: Di.sl<ThemeCubit>()),
        BlocProvider.value(value: Di.sl<LocaleCubit>()),
        BlocProvider.value(value: Di.sl<OnboardingCubit>()),
        BlocProvider<UserAuthCubit>(create: (_) => Di.sl<UserAuthCubit>()),
        BlocProvider<CartCubit>(
          create: (_) {
            final cubit = Di.sl<CartCubit>();
            final userId = _activeUserId;
            if (userId != null) cubit.initialize(userId);
            return cubit;
          },
        ),
        BlocProvider<AddressCubit>(
          create: (_) {
            final cubit = Di.sl<AddressCubit>();
            if (_activeUserId != null) {
              cubit.loadAddresses();
            }
            return cubit;
          },
        ),
        BlocProvider<NotificationsCubit>(
          create: (_) {
            final cubit = Di.sl<NotificationsCubit>();
            final userId = _activeUserId;
            if (userId != null) cubit.loadNotifications(userId);
            return cubit;
          },
        ),
        BlocProvider<OrderCubit>(
          create: (context) {
            final cubit = Di.sl<OrderCubit>(
              param1: context.read<NotificationsCubit>(),
            );
            final userId = _activeUserId;
            if (userId != null) {
              cubit
                ..loadActiveOrder()
                ..loadOrderHistory(userId);
            }
            return cubit;
          },
        ),
        BlocProvider<SettingsCubit>(create: (_) => Di.sl<SettingsCubit>()),
        BlocProvider<UpdateCheckCubit>(
          create: (_) => Di.sl<UpdateCheckCubit>(),
        ),
        BlocProvider<MapLocationCubit>(
          create: (_) => Di.sl<MapLocationCubit>(),
        ),
        BlocProvider<FavouriteCubit>(create: (_) => Di.sl<FavouriteCubit>()),
        BlocProvider<CategoriesCubit>(
          create: (_) => Di.sl<CategoriesCubit>()..loadCategories(),
        ),
        BlocProvider<RestaurantsCubit>(
          create: (_) => Di.sl<RestaurantsCubit>()..loadRestaurants(),
        ),
        BlocProvider<FoodItemCubit>(
          create: (_) => Di.sl<FoodItemCubit>()..loadFoodItem(),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<UserAuthCubit, UserAuthState>(
            listener: (context, state) {
              state.whenOrNull(
                loggedOut: () {
                  if (_activeUserId == null) return;
                  _activeUserId = null;
                  context.read<FavouriteCubit>().bindUser(null);
                  context.read<CartCubit>().clearSession();
                  context.read<OrderCubit>().clearSession();
                  context.read<AddressCubit>().clearSession();
                  context.read<NotificationsCubit>().clearSession();
                  Di.sl<GoRouter>().refresh();
                },
                loggedIn: (user) {
                  final userId =
                      user.id ?? Di.sl<AuthRepository>().currentUserId;
                  if (userId == null || userId == _activeUserId) return;
                  _activeUserId = userId;
                  context.read<FavouriteCubit>().bindUser(userId);
                  context.read<AddressCubit>().loadAddresses();
                  context.read<CartCubit>().initialize(userId);
                  context.read<NotificationsCubit>().loadNotifications(userId);
                  context.read<OrderCubit>()
                    ..loadActiveOrder()
                    ..loadOrderHistory(userId);
                  saveFcmToken(database: Di.sl<FirebaseFirestore>());
                  Di.sl<GoRouter>().refresh();
                },
              );
            },
          ),
          BlocListener<SettingsCubit, SettingsState>(
            listenWhen: (prev, curr) =>
                prev.isDarkMode != curr.isDarkMode ||
                prev.themeIndex != curr.themeIndex ||
                prev.languageCode != curr.languageCode,
            listener: (context, settings) {
              final themeCubit = context.read<ThemeCubit>();
              final desiredMode = settings.isDarkMode
                  ? ThemeMode.dark
                  : ThemeMode.light;
              if (themeCubit.state.mode != desiredMode) {
                themeCubit.setThemeMode(desiredMode);
              }
              if (themeCubit.state.accentIndex != settings.themeIndex) {
                themeCubit.setAccentIndex(settings.themeIndex);
              }
              final localeCubit = context.read<LocaleCubit>();
              if (localeCubit.state.languageCode != settings.languageCode) {
                localeCubit.setByCode(settings.languageCode);
              }
            },
          ),
        ],
        child: ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          builder: (context, child) {
            final themeState = context.watch<ThemeCubit>().state;
            final locale = context.watch<LocaleCubit>().state;
            return MaterialApp.router(
              scaffoldMessengerKey: CustomFeedbackHelper.messengerKey,
              theme: AppTheme.build(
                brightness: Brightness.light,
                accentIndex: themeState.accentIndex,
              ),
              darkTheme: AppTheme.build(
                brightness: Brightness.dark,
                accentIndex: themeState.accentIndex,
              ),
              themeMode: themeState.mode,
              routerConfig: Di.sl<GoRouter>(),
              debugShowCheckedModeBanner: false,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: locale,
              localizationsDelegates: const [
                ...appLocalizationsDelegates,
                FormBuilderLocalizations.delegate,
              ],
            );
          },
        ),
      ),
    );
  }
}
