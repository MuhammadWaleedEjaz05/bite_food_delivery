import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/app/theme/app_theme.dart';
import 'package:bite_food_delivery/features/authentication/bloc/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/dashboard/widgets/dashboard_navigation_bar.dart';
import 'package:bite_food_delivery/features/profile/pages/profile_screen.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _GuestAuthCubit extends UserAuthCubit {
  _GuestAuthCubit() : super(autoCheck: false) {
    emit(const UserLoggedOut());
  }
  @override
  Future<void> checkAuthStatus() async {}
}

Future<void> _pumpGuest(
  WidgetTester tester, {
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

  final auth = _GuestAuthCubit();
  addTearDown(auth.close);

  await tester.pumpWidget(
    BlocProvider<UserAuthCubit>.value(
      value: auth,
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
          home: Scaffold(
            extendBody: true,
            body: const ProfileScreen(),
            bottomNavigationBar: DashboardNavigationBar(
              index: 3,
              labels: const ['Home', 'Discover', 'Orders', 'Account'],
              onSelected: (_) {},
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  for (final locale in ['en', 'ar', 'ur', 'de']) {
    testWidgets('Guest profile narrow 200% text in $locale', (tester) async {
      await _pumpGuest(
        tester,
        locale: locale,
        width: 320,
        height: 640,
        scale: 2,
        brightness: Brightness.dark,
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -300));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  for (final brightness in Brightness.values) {
    testWidgets('capture profile-guest ${brightness.name}', (tester) async {
      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

      await _pumpGuest(tester, brightness: brightness);
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File(
          'docs/previews/profile-guest-${brightness.name}.png',
        ).writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      expect(tester.takeException(), isNull);
    });
  }
}
