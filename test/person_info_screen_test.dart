import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/app/theme/app_theme.dart';
import 'package:bite_food_delivery/features/authentication/bloc/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/models/user_model.dart';
import 'package:bite_food_delivery/features/profile/pages/person_info_screen.dart';
import 'package:bite_food_delivery/features/profile/widgets/profile_edit_dialog.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _FakeAuth extends UserAuthCubit {
  _FakeAuth({required UserModel user}) : super(autoCheck: false) {
    emit(UserLoggedIn(user));
  }

  Map<String, dynamic>? savedPatch;

  @override
  Future<void> checkAuthStatus() async {}

  @override
  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    savedPatch = data;
  }
}

const _sampleUser = UserModel(
  id: 'user-1',
  fullName: 'Muhammad Waleed Ejaz',
  email: 'm.waleedejaz2003@gmail.com',
  phoneNumber: '+923009633165',
  bio: null,
);

Future<void> _pumpPersonInfo(
  WidgetTester tester, {
  _FakeAuth? auth,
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

  final cubit = auth ?? _FakeAuth(user: _sampleUser);
  if (auth == null) addTearDown(cubit.close);

  await tester.pumpWidget(
    BlocProvider<UserAuthCubit>.value(
      value: cubit,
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
          home: const PersonInfoScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('PersonInfoScreen shows real completion meter and edit dialog', (
    tester,
  ) async {
    final auth = _FakeAuth(user: _sampleUser);
    addTearDown(auth.close);
    await _pumpPersonInfo(tester, auth: auth);

    expect(find.text('75%'), findsOneWidget);
    expect(find.text('3 of 4 details added'), findsOneWidget);
    expect(find.text('Add'), findsOneWidget);

    await tester.tap(find.text('Bio'));
    await tester.pumpAndSettle();
    expect(find.byType(ProfileEditDialog), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Coffee & burger fan');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(auth.savedPatch, {'bio': 'Coffee & burger fan'});
  });

  for (final locale in ['en', 'ar', 'ur', 'de']) {
    testWidgets('PersonInfoScreen narrow 200% text in $locale', (tester) async {
      await _pumpPersonInfo(
        tester,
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
    testWidgets('capture person-info ${brightness.name} preview', (
      tester,
    ) async {
      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

      await _pumpPersonInfo(tester, brightness: brightness);
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('docs/previews/person-info-${brightness.name}.png');
        file.parent.createSync(recursive: true);
        file.writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      expect(tester.takeException(), isNull);
    });
  }
}
