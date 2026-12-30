import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/app/theme/app_theme.dart';
import 'package:bite_food_delivery/features/authentication/bloc/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/models/user_model.dart';
import 'package:bite_food_delivery/features/notifications/bloc/notifications_cubit.dart';
import 'package:bite_food_delivery/features/notifications/models/notification_model.dart';
import 'package:bite_food_delivery/features/notifications/pages/notification_screen.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _FakeAuth extends UserAuthCubit {
  _FakeAuth() : super(autoCheck: false) {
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
  @override
  Future<void> checkAuthStatus() async {}
}

class _FakeNotifications extends NotificationsCubit {
  _FakeNotifications(List<NotificationModel> items) {
    emit(NotificationsLoaded(items));
  }
  @override
  Future<void> markAllAsRead(String userId) async {}
  @override
  Future<void> markAsRead(String notificationId, String userId) async {}
}

final _sampleItems = [
  NotificationModel(
    id: 'n1',
    userId: 'user-1',
    title: 'Order Delivered',
    body: 'Your order from Bite Kitchen has arrived safely.',
    type: 'order_delivered',
    orderId: 'order-123',
    createdAt: DateTime(2026, 12, 30, 14, 45),
    isRead: false,
  ),
  NotificationModel(
    id: 'n2',
    userId: 'user-1',
    title: 'Weekend Menu Update',
    body: 'Explore newly opened kitchens delivering near you.',
    type: 'promotion',
    createdAt: DateTime(2026, 12, 29, 18, 10),
    isRead: true,
  ),
];

Future<void> _pumpNotifications(
  WidgetTester tester, {
  List<NotificationModel> items = const [],
  String locale = 'en',
  double scale = 1,
  double width = 390,
  double height = 844,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final auth = _FakeAuth();
  final notifs = _FakeNotifications(items);
  addTearDown(auth.close);
  addTearDown(notifs.close);

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider<UserAuthCubit>.value(value: auth),
        BlocProvider<NotificationsCubit>.value(value: notifs),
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
          home: const NotificationScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  for (final locale in ['en', 'ar', 'ur', 'de']) {
    testWidgets('NotificationScreen narrow 200% text in $locale', (
      tester,
    ) async {
      await _pumpNotifications(
        tester,
        items: _sampleItems,
        locale: locale,
        width: 320,
        height: 640,
        scale: 2,
        brightness: Brightness.dark,
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  for (final brightness in Brightness.values) {
    testWidgets('capture notifications empty & populated ${brightness.name}', (
      tester,
    ) async {
      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

      await _pumpNotifications(tester, items: const [], brightness: brightness);
      final b1 = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await b1.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File(
          'docs/previews/notifications-empty-${brightness.name}.png',
        ).writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });

      await _pumpNotifications(
        tester,
        items: _sampleItems,
        brightness: brightness,
      );
      final b2 = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await b2.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File(
          'docs/previews/notifications-populated-${brightness.name}.png',
        ).writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      expect(tester.takeException(), isNull);
    });
  }
}
