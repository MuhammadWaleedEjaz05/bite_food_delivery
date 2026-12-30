import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/app/theme/app_theme.dart';
import 'package:bite_food_delivery/features/authentication/bloc/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/models/user_model.dart';
import 'package:bite_food_delivery/features/dashboard/widgets/dashboard_navigation_bar.dart';
import 'package:bite_food_delivery/features/notifications/bloc/notifications_cubit.dart';
import 'package:bite_food_delivery/features/orders/bloc/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/models/order_model.dart';
import 'package:bite_food_delivery/features/orders/pages/orders_screen.dart';
import 'package:bite_food_delivery/features/orders/widgets/orders_guest_card.dart';
import 'package:bite_food_delivery/features/orders/widgets/orders_live_hero_card.dart';
import 'package:bite_food_delivery/features/payments/models/credit_card_model.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/restaurants_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'catalog_state_test.dart' as fixtures;

class _FakeNotifications extends NotificationsCubit {
  @override
  Future<void> notifyOrderStatusChanged(OrderModel order) async {}
}

class _FakeAuthCubit extends UserAuthCubit {
  _FakeAuthCubit({bool signedIn = true}) {
    if (signedIn) {
      emit(
        const UserLoggedIn(
          UserModel(
            id: 'user-1',
            fullName: 'Sara Khan',
            email: 'sara@example.com',
          ),
        ),
      );
    }
  }

  @override
  Future<void> checkAuthStatus() async {}
}

class _FakeOrderCubit extends OrderCubit {
  _FakeOrderCubit({
    required super.notificationsCubit,
    OrderModel? active,
    List<OrderModel>? history,
  }) : _active = active {
    if (active != null) emit(ActiveOrderUpdated(active));
    if (history != null) emit(OrderHistoryLoaded(history));
  }

  final OrderModel? _active;

  @override
  OrderModel? get activeOrder => _active;

  @override
  bool get hasActiveOrder =>
      _active != null &&
      _active.orderStatus != OrderStatus.delivered &&
      _active.orderStatus != OrderStatus.cancelled;
}

final _activeOrder = OrderModel(
  orderId: 'order-12345678',
  userId: 'user-1',
  restaurantId: fixtures.restaurant.id,
  cartID: 'cart-1',
  totalPrice: 1450.0,
  deliveryAddressId: 'addr-1',
  paymentMethod: CreditCardType.onCash,
  orderPlacedAt: DateTime(2026, 12, 30, 14, 30),
  orderStatus: OrderStatus.preparing,
  isPaid: false,
);

final _pastOrder = OrderModel(
  orderId: 'order-87654321',
  userId: 'user-1',
  restaurantId: fixtures.restaurant.id,
  cartID: 'cart-0',
  totalPrice: 980.0,
  deliveryAddressId: 'addr-1',
  paymentMethod: CreditCardType.visa,
  orderPlacedAt: DateTime(2026, 12, 28, 19, 15),
  orderStatus: OrderStatus.delivered,
  isPaid: true,
);

Future<void> _pumpOrdersHub(
  WidgetTester tester, {
  bool signedIn = true,
  OrderModel? activeOrder,
  List<OrderModel>? history,
  bool withNavBar = false,
  String locale = 'en',
  double scale = 1,
  double width = 375,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = Size(width, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final notifications = _FakeNotifications();
  final auth = _FakeAuthCubit(signedIn: signedIn);
  final orderCubit = _FakeOrderCubit(
    notificationsCubit: notifications,
    active: activeOrder,
    history: history,
  );
  final restaurants = RestaurantsCubit(
    fixtures.FakeRestaurants()..items = [fixtures.restaurant],
  )..loadRestaurants();
  addTearDown(notifications.close);
  addTearDown(auth.close);
  addTearDown(orderCubit.close);
  addTearDown(restaurants.close);

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider<UserAuthCubit>.value(value: auth),
        BlocProvider<OrderCubit>.value(value: orderCubit),
        BlocProvider<RestaurantsCubit>.value(value: restaurants),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        builder: (_, _) => MaterialApp(
          theme: AppTheme.build(brightness: brightness),
          locale: Locale(locale),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: withNavBar
              ? Scaffold(
                  extendBody: true,
                  body: const OrdersScreen(),
                  bottomNavigationBar: DashboardNavigationBar(
                    index: 2,
                    labels: const ['Home', 'Discover', 'Orders', 'Account'],
                    onSelected: (_) {},
                  ),
                )
              : const OrdersScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('OrdersScreen shows guest card when logged out', (tester) async {
    await _pumpOrdersHub(tester, signedIn: false);
    expect(find.byType(OrdersGuestCard), findsOneWidget);
    expect(find.text('Track Your Orders Live'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('OrdersScreen shows idle state when no active order', (
    tester,
  ) async {
    await _pumpOrdersHub(tester, signedIn: true);
    expect(find.byType(OrdersLiveHeroCard), findsNothing);
    expect(find.text('No ongoing orders'), findsOneWidget);
    expect(find.text('Order History'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'OrdersScreen shows live hero card and recent orders when loaded',
    (tester) async {
      await _pumpOrdersHub(
        tester,
        signedIn: true,
        activeOrder: _activeOrder,
        history: [_activeOrder, _pastOrder],
      );
      expect(find.byType(OrdersLiveHeroCard), findsOneWidget);
      expect(find.text('LIVE ORDER'), findsOneWidget);
      expect(find.text('Track Order'), findsOneWidget);
      expect(find.text('Recent Orders'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  for (final locale in ['en', 'ar', 'ur', 'de']) {
    testWidgets('OrdersScreen narrow 200% text active in $locale', (
      tester,
    ) async {
      await _pumpOrdersHub(
        tester,
        signedIn: true,
        activeOrder: _activeOrder,
        history: [_activeOrder, _pastOrder],
        locale: locale,
        width: 320,
        scale: 2,
        brightness: Brightness.dark,
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  for (final brightness in Brightness.values) {
    testWidgets('capture orders ${brightness.name} preview', (tester) async {
      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

      await _pumpOrdersHub(
        tester,
        signedIn: true,
        activeOrder: _activeOrder,
        history: [_activeOrder, _pastOrder],
        withNavBar: true,
        brightness: brightness,
      );
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('docs/previews/orders-${brightness.name}.png');
        file.parent.createSync(recursive: true);
        file.writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      expect(tester.takeException(), isNull);
    });
  }
}
