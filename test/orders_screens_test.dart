import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/bloc/states/order_state.dart';
import 'package:bite_food_delivery/features/orders/data/models/order_model.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/orders/domain/usecases/order_usecases.dart';
import 'package:bite_food_delivery/features/orders/presentation/pages/order_history_screen.dart';
import 'package:bite_food_delivery/features/orders/presentation/pages/track_order_screen.dart';
import 'package:bite_food_delivery/features/orders/presentation/widgets/courier_contact_card.dart';
import 'package:bite_food_delivery/features/orders/presentation/widgets/order_history_card.dart';
import 'package:bite_food_delivery/features/payments/domain/entity/credit_card_entity.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/features/notifications/bloc/cubit/notifications_cubit.dart';
import 'package:bite_food_delivery/features/notifications/domain/usecases/notification_usecases.dart';
import 'package:bite_food_delivery/core/services/phone_call/phone_call_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dartz/dartz.dart';
import 'catalog_state_test.dart' as fixtures;
import 'support/test_doubles.dart';

class _ControlledOrderRepository extends StubOrderRepository {
  final activeController =
      StreamController<Either<Failures, OrderEntity>>.broadcast();
  final historyController =
      StreamController<Either<Failures, List<OrderEntity>>>.broadcast();
  OrderEntity? orderByIdResult;
  int savedCount = 0;
  int watchActiveCount = 0;
  @override
  String? get currentUserId => 'user-1';
  @override
  Stream<Either<Failures, OrderEntity>> watchActiveOrder(String id) {
    watchActiveCount++;
    return activeController.stream;
  }

  @override
  Future<Either<Failures, OrderEntity?>> getOrderById(String id) async =>
      Right(orderByIdResult);
  @override
  Future<Either<Failures, Unit>> saveActiveOrder(OrderEntity o) async {
    savedCount++;
    return const Right(unit);
  }

  @override
  Stream<Either<Failures, List<OrderEntity>>> watchOrderHistory(String uid) =>
      historyController.stream;
  Future<void> dispose() async {
    await activeController.close();
    await historyController.close();
  }
}

class FakeNotificationsCubit extends NotificationsCubit {
  FakeNotificationsCubit._(StubNotificationRepository repo)
    : super(
        watchNotifications: WatchNotificationsUsecase(repo),
        addNotification: AddNotificationUsecase(repo),
        markAsRead: MarkNotificationReadUsecase(repo),
        markAllAsRead: MarkAllNotificationsReadUsecase(repo),
        deleteNotification: DeleteNotificationUsecase(repo),
        repository: repo,
      );
  factory FakeNotificationsCubit() =>
      FakeNotificationsCubit._(StubNotificationRepository());
  final List<OrderEntity> notifications = [];
  @override
  Future<void> notifyOrderStatusChanged(OrderEntity order) async {
    notifications.add(order);
  }
}

class FakePhoneCallCubit extends PhoneCallCubit {
  String? calledNumber;
  @override
  Future<void> makePhoneCall(String phoneNumber) async {
    calledNumber = phoneNumber;
  }
}

final testOrder = OrderEntity(
  orderId: 'order-12345678',
  userId: 'user-1',
  restaurantId: '1',
  cartID: 'cart-1',
  totalPrice: 1450.0,
  deliveryAddressId: 'addr-1',
  paymentMethod: CreditCardType.onCash,
  orderPlacedAt: DateTime(2026, 11, 12, 14, 30),
  orderStatus: OrderStatus.preparing,
  isPaid: false,
);

class TestOrderCubit extends OrderCubit {
  OrderEntity? _testActive;

  TestOrderCubit._(
    StubOrderRepository repo, {
    required super.notificationsCubit,
    OrderEntity? active,
    List<OrderEntity>? history,
  }) : _testActive = active,
       super(
         repository: repo,
         watchActiveOrder: WatchActiveOrderUsecase(repo),
         watchOrderHistory: WatchOrderHistoryUsecase(repo),
         getOrderById: GetOrderByIdUsecase(repo),
         clearOrderHistory: ClearOrderHistoryUsecase(repo),
         updateOrderStatus: UpdateOrderStatusUsecase(repo),
         cancelOrder: CancelOrderUsecase(repo),
         reorderFromHistory: ReorderFromHistoryUsecase(repo),
       ) {
    if (active != null) {
      emit(OrderState.activeUpdated(active));
    }
    if (history != null) {
      emit(OrderState.historyLoaded(history));
    }
  }

  factory TestOrderCubit({
    required NotificationsCubit notificationsCubit,
    OrderEntity? active,
    List<OrderEntity>? history,
  }) => TestOrderCubit._(
    StubOrderRepository(),
    notificationsCubit: notificationsCubit,
    active: active,
    history: history,
  );

  @override
  OrderEntity? get activeOrder => _testActive ?? super.activeOrder;

  @override
  OrderEntity? get trackedOrder => _testActive ?? super.trackedOrder;

  @override
  bool get hasActiveOrder =>
      activeOrder != null &&
      activeOrder!.orderStatus != OrderStatus.delivered &&
      activeOrder!.orderStatus != OrderStatus.cancelled;

  void setActive(OrderEntity? order) {
    _testActive = order;
    if (order != null) {
      emit(OrderState.activeUpdated(order));
    } else {
      emit(const OrderState.initial());
    }
  }
}

Future<void> pumpOrderHistory(
  WidgetTester tester, {
  List<OrderEntity> orders = const [],
  String locale = 'en',
  double scale = 1,
  double width = 375,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = Size(width, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final notifications = FakeNotificationsCubit();
  final orderCubit = TestOrderCubit(
    notificationsCubit: notifications,
    history: orders,
  );
  final restaurants = buildTestRestaurantsCubit(
    fixtures.FakeRestaurants()..items = [fixtures.restaurant],
  );
  addTearDown(orderCubit.close);
  addTearDown(restaurants.close);
  addTearDown(notifications.close);

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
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
          home: const OrderHistoryScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<FakePhoneCallCubit> pumpTrackOrder(
  WidgetTester tester, {
  OrderEntity? activeOrder,
  String locale = 'en',
  double scale = 1,
  double width = 375,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = Size(width, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final notifications = FakeNotificationsCubit();
  final phoneCubit = FakePhoneCallCubit();
  final orderCubit = TestOrderCubit(
    notificationsCubit: notifications,
    active: activeOrder ?? testOrder,
  );
  final restaurants = buildTestRestaurantsCubit(
    fixtures.FakeRestaurants()..items = [fixtures.restaurant],
  );
  addTearDown(orderCubit.close);
  addTearDown(restaurants.close);
  addTearDown(notifications.close);
  addTearDown(phoneCubit.close);

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider<OrderCubit>.value(value: orderCubit),
        BlocProvider<RestaurantsCubit>.value(value: restaurants),
        BlocProvider<PhoneCallCubit>.value(value: phoneCubit),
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
          home: const TrackOrderScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return phoneCubit;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, (
      MethodCall methodCall,
    ) async {
      switch (methodCall.method) {
        case 'create':
          return 0;
        case 'dispose':
          return null;
        case 'resize':
          return const <String, dynamic>{'width': 0.0, 'height': 0.0};
        case 'touch':
          return null;
        case 'setDirection':
          return null;
        case 'clearFocus':
          return null;
        default:
          return null;
      }
    });
    for (var i = 0; i < 50; i++) {
      messenger.setMockMethodCallHandler(
        MethodChannel('plugins.flutter.io/google_maps_$i'),
        (MethodCall methodCall) async {
          return null;
        },
      );
    }
  });

  test('OrderEntity serialization, deserialization, copyWith', () {
    final json = OrderModel.fromEntity(testOrder).toJson();
    expect(json['orderId'], 'order-12345678');
    expect(json['totalPrice'], 1450.0);
    expect(json['orderStatus'], 'preparing');
    expect(json['paymentMethod'], 'onCash');

    final parsed = OrderModel.fromJson(json).toEntity();
    expect(parsed.orderId, testOrder.orderId);
    expect(parsed.totalPrice, 1450.0);
    expect(parsed.orderStatus, OrderStatus.preparing);

    final updated = testOrder.copyWith(orderStatus: OrderStatus.cancelled);
    expect(updated.orderStatus, OrderStatus.cancelled);
    expect(updated.totalPrice, 1450.0);
  });

  test(
    'loadOrderById does not persist or watch delivered orders as active',
    () async {
      final repo = _ControlledOrderRepository()
        ..orderByIdResult = testOrder.copyWith(
          orderStatus: OrderStatus.delivered,
        );
      final notifications = FakeNotificationsCubit();
      final cubit = buildTestOrderCubit(
        notificationsCubit: notifications,
        repository: repo,
      );
      addTearDown(repo.dispose);
      addTearDown(notifications.close);
      addTearDown(cubit.close);

      await cubit.loadOrderById(testOrder.orderId);
      expect(repo.savedCount, 0);
      expect(repo.watchActiveCount, 0);
      expect(cubit.activeOrder, isNull);
      expect(cubit.trackedOrder?.orderStatus, OrderStatus.delivered);
      expect(cubit.hasActiveOrder, isFalse);
    },
  );

  test(
    'loadOrderById on delivered order preserves a different live activeOrder',
    () async {
      final repo = _ControlledOrderRepository()..orderByIdResult = testOrder;
      final notifications = FakeNotificationsCubit();
      final cubit = buildTestOrderCubit(
        notificationsCubit: notifications,
        repository: repo,
      );
      addTearDown(repo.dispose);
      addTearDown(notifications.close);
      addTearDown(cubit.close);

      await cubit.loadOrderById(testOrder.orderId);
      expect(cubit.activeOrder?.orderId, testOrder.orderId);

      final pastOrder = testOrder.copyWith(
        orderId: 'past-order-99',
        orderStatus: OrderStatus.delivered,
      );
      repo.orderByIdResult = pastOrder;
      await cubit.loadOrderById(pastOrder.orderId);

      expect(cubit.activeOrder?.orderId, testOrder.orderId);
      expect(cubit.trackedOrder?.orderId, pastOrder.orderId);
      expect(cubit.hasActiveOrder, isTrue);

      cubit.clearInspectedOrder();
      expect(cubit.trackedOrder?.orderId, testOrder.orderId);
    },
  );

  test(
    'active order listener clears active order when status becomes cancelled',
    () async {
      final repo = _ControlledOrderRepository()..orderByIdResult = testOrder;
      final notifications = FakeNotificationsCubit();
      final cubit = buildTestOrderCubit(
        notificationsCubit: notifications,
        repository: repo,
      );
      addTearDown(repo.dispose);
      addTearDown(notifications.close);
      addTearDown(cubit.close);

      await cubit.loadOrderById(testOrder.orderId);
      expect(cubit.hasActiveOrder, isTrue);

      final cancelled = testOrder.copyWith(orderStatus: OrderStatus.cancelled);
      repo.activeController.add(Right(cancelled));
      await Future<void>.delayed(Duration.zero);

      expect(cubit.activeOrder, isNull);
      expect(cubit.hasActiveOrder, isFalse);
      expect(cubit.state, OrderState.cancelled(cancelled));
    },
  );

  test('OrderCubit.clearSession cancels history subscription', () async {
    final repo = _ControlledOrderRepository();
    final notifications = FakeNotificationsCubit();
    final cubit = buildTestOrderCubit(
      notificationsCubit: notifications,
      repository: repo,
    );
    addTearDown(repo.dispose);
    addTearDown(notifications.close);
    addTearDown(cubit.close);

    cubit.loadOrderHistory('user-1');
    repo.historyController.add(Right([testOrder]));
    await Future<void>.delayed(Duration.zero);
    expect(
      cubit.state.whenOrNull(historyLoaded: (orders) => orders.length),
      1,
    );

    cubit.clearSession();
    expect(cubit.state, const OrderState.initial());
    repo.historyController.add(Right([testOrder]));
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state, const OrderState.initial());
  });

  testWidgets('TrackOrderScreen handles short order IDs safely', (tester) async {
    await pumpTrackOrder(tester, activeOrder: testOrder.copyWith(orderId: 'o1'));
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('#o1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('OrderHistoryScreen renders tabs and cards', (tester) async {
    final completed = testOrder.copyWith(
      orderId: 'past-order-1',
      orderStatus: OrderStatus.delivered,
    );
    await pumpOrderHistory(tester, orders: [testOrder, completed]);

    expect(find.byType(OrderHistoryCard), findsOneWidget); // In Ongoing tab
    expect(find.text('Ongoing'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);

    // Switch to History tab
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();

    expect(find.byType(OrderHistoryCard), findsOneWidget); // In History tab
    expect(find.text('Reorder'), findsOneWidget);
  });

  for (final locale in ['en', 'ar', 'ur', 'de']) {
    testWidgets('OrderHistoryScreen supports narrow 200% text in $locale', (
      tester,
    ) async {
      await pumpOrderHistory(
        tester,
        orders: [testOrder],
        locale: locale,
        width: 320,
        scale: 2,
        brightness: Brightness.dark,
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -300));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  for (final status in OrderStatus.values) {
    testWidgets(
      'TrackOrderScreen handles ${status.name} state without crashing',
      (tester) async {
        final o = testOrder.copyWith(orderStatus: status);
        await pumpTrackOrder(tester, activeOrder: o);
        expect(find.byType(TrackOrderScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('TrackOrderScreen allows calling courier on ongoing orders', (
    tester,
  ) async {
    final phone = await pumpTrackOrder(tester, activeOrder: testOrder);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -350));
    await tester.pumpAndSettle();
    expect(find.byType(CourierContactCard), findsOneWidget);

    await tester.tap(find.byIcon(Icons.phone_rounded));
    await tester.pumpAndSettle();
    expect(phone.calledNumber, isNotNull);
  });

  for (final locale in ['en', 'ar', 'ur', 'de']) {
    testWidgets('TrackOrderScreen supports narrow 200% text in $locale', (
      tester,
    ) async {
      await pumpTrackOrder(
        tester,
        activeOrder: testOrder,
        locale: locale,
        width: 320,
        scale: 2,
        brightness: Brightness.dark,
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -300));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  for (final brightness in Brightness.values) {
    testWidgets('capture ${brightness.name} orders and tracking previews', (
      tester,
    ) async {
      final loader = FontLoader('Sen')
        ..addFont(rootBundle.load('assets/fonts/Sen.ttf'));
      await loader.load();
      final icons = FontLoader('MaterialIcons')
        ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
      await icons.load();

      await pumpOrderHistory(
        tester,
        orders: [testOrder],
        brightness: brightness,
      );
      final boundary1 = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await boundary1.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('docs/previews/order-history-${brightness.name}.png');
        file.parent.createSync(recursive: true);
        file.writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });

      await pumpTrackOrder(
        tester,
        activeOrder: testOrder,
        brightness: brightness,
      );
      final boundary2 = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await boundary2.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('docs/previews/track-order-${brightness.name}.png');
        file.parent.createSync(recursive: true);
        file.writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });

      expect(tester.takeException(), isNull);
    });
  }
}
