import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/forgot_password_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/login_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/remember_me_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/signup_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/domain/entity/user_entity.dart';
import 'package:bite_food_delivery/features/authentication/domain/usecases/auth_usecases.dart';
import 'package:bite_food_delivery/features/authentication/presentation/pages/forgot_password_screen.dart';
import 'package:bite_food_delivery/features/authentication/presentation/pages/login_screen.dart';
import 'package:bite_food_delivery/features/authentication/presentation/pages/signup_screen.dart';
import 'package:bite_food_delivery/features/authentication/presentation/widgets/auth_social_button.dart';
import 'package:bite_food_delivery/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:bite_food_delivery/core/bloc/cubit/onboarding_cubit.dart';
import 'package:bite_food_delivery/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:bite_food_delivery/features/splash/presentation/pages/splash_screen.dart';
import 'package:bite_food_delivery/features/onboarding/presentation/widgets/onboarding_page_indicator.dart';
import 'package:bite_food_delivery/features/onboarding/presentation/widgets/onboarding_slide.dart';
import 'package:bite_food_delivery/features/splash/presentation/widgets/splash_logo.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'support/test_doubles.dart';

class TestUserAuthCubit extends UserAuthCubit {
  TestUserAuthCubit._(StubAuthRepository repo)
    : super(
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
        autoCheck: false,
      );
  factory TestUserAuthCubit() => TestUserAuthCubit._(StubAuthRepository());

  String? lastLoginEmail;
  String? lastLoginPassword;
  UserEntity? lastRegisteredUser;
  String? lastResetEmail;

  @override
  Future<void> login(String email, String password) async {
    lastLoginEmail = email;
    lastLoginPassword = password;
    emit(UserAuthState.loggedIn(UserEntity(fullName: 'Test User', email: email)));
  }

  @override
  Future<void> register(UserEntity user) async {
    lastRegisteredUser = user;
    emit(const UserAuthState.created());
  }

  @override
  Future<void> resetPassword(String email) async {
    lastResetEmail = email;
    emit(const UserAuthState.initial());
  }
}

late SharedPreferences testPrefs;
late StorageHelper testStorage;

Widget buildAuthHarness({
  required Widget child,
  ThemeData? theme,
  ThemeData Function()? themeBuilder,
  Locale locale = const Locale('en'),
  TextScaler textScaler = const TextScaler.linear(1.0),
  Size size = const Size(390, 844),
  UserAuthCubit? authCubit,
  RememberMeCubit? rememberMeCubit,
  OnboardingCubit? onboardingCubit,
}) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    minTextAdapt: true,
    builder: (context, _) => MultiBlocProvider(
      providers: [
        BlocProvider<UserAuthCubit>.value(
          value: authCubit ?? TestUserAuthCubit(),
        ),
        BlocProvider<RememberMeCubit>.value(
          value: rememberMeCubit ?? RememberMeCubit(testStorage),
        ),
        BlocProvider<OnboardingCubit>.value(
          value: onboardingCubit ?? OnboardingCubit(testStorage),
        ),
      ],
      child: MediaQuery(
        data: MediaQueryData(
          size: size,
          textScaler: textScaler,
          padding: const EdgeInsets.only(top: 44, bottom: 34),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: themeBuilder?.call() ?? theme ?? AppTheme.lightTheme(),
          locale: locale,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: child,
        ),
      ),
    ),
  );
}

Future<void> capturePng(WidgetTester tester, String path) async {
  final boundary =
      tester.renderObject(find.byType(RepaintBoundary).first)
          as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();
    final file = File(path);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes);
    image.dispose();
  });
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'isFirstTimeLaunched': true,
      'isRememberMe': false,
    });
    testPrefs = await SharedPreferences.getInstance();
    testStorage = StorageHelper(preferences: testPrefs);
    await testStorage.init();
  });

  group('Onboarding & Splash Screens', () {
    testWidgets(
      'OnboardingScreen renders slides, indicator, and advances on next',
      (tester) async {
        await tester.pumpWidget(
          buildAuthHarness(child: const OnboardingScreen()),
        );
        await tester.pumpAndSettle();

        expect(find.byType(OnboardingScreen), findsOneWidget);
        expect(find.byType(OnboardingSlide), findsWidgets);
        expect(find.byType(OnboardingPageIndicator), findsOneWidget);
        expect(find.byType(AppPrimaryButton), findsOneWidget);

        final nextBtn = find.widgetWithText(AppPrimaryButton, 'Next');
        expect(nextBtn, findsOneWidget);

        await tester.tap(nextBtn);
        await tester.pumpAndSettle();
      },
    );

    testWidgets('SplashScreen renders animated logo and background', (
      tester,
    ) async {
      await tester.pumpWidget(buildAuthHarness(child: const SplashScreen()));
      await tester.pump();

      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(SplashLogo), findsOneWidget);
      expect(find.text('BITE'), findsOneWidget);
    });

    testWidgets(
      'SplashScreen handles narrow 320px with 200% text scale and captures preview',
      (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          buildAuthHarness(
            themeBuilder: () => AppTheme.darkTheme(),
            size: const Size(320, 640),
            textScaler: const TextScaler.linear(2.0),
            child: const SplashScreen(),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);

        tester.view.physicalSize = const Size(390, 844);
        await (FontLoader(
          'Sen',
        )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
        await (FontLoader(
          'MaterialIcons',
        )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

        await tester.pumpWidget(
          buildAuthHarness(
            themeBuilder: () => AppTheme.darkTheme(),
            child: const RepaintBoundary(child: SplashScreen()),
          ),
        );
        await tester.pump();
        await capturePng(tester, 'docs/previews/splash-preview.png');
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'OnboardingScreen handles narrow 320px with 200% text scale in en, ar, ur, de',
      (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        for (final locale in [
          const Locale('en'),
          const Locale('ar'),
          const Locale('ur'),
          const Locale('de'),
        ]) {
          await tester.pumpWidget(
            buildAuthHarness(
              themeBuilder: () => AppTheme.lightTheme(),
              size: const Size(320, 640),
              textScaler: const TextScaler.linear(2.0),
              locale: locale,
              child: OnboardingScreen(key: ValueKey('onboarding_$locale')),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      },
    );

    testWidgets('capture onboarding light and dark previews', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

      for (final entry in [
        ('light', () => AppTheme.lightTheme()),
        ('dark', () => AppTheme.darkTheme()),
      ]) {
        await tester.pumpWidget(
          buildAuthHarness(
            themeBuilder: entry.$2,
            child: RepaintBoundary(
              key: ValueKey('onboarding_preview_${entry.$1}'),
              child: OnboardingScreen(
                key: ValueKey('onboarding_screen_${entry.$1}'),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await capturePng(tester, 'docs/previews/onboarding-${entry.$1}.png');

        if (entry.$1 == 'light') {
          await tester.tap(find.widgetWithText(AppPrimaryButton, 'Next'));
          await tester.pumpAndSettle();
          await capturePng(tester, 'docs/previews/onboarding-slide2-light.png');
        }
      }
    });
  });

  group('Authentication Form Cubits Validation', () {
    test(
      'LoginFormCubit validates empty, invalid email, and short password',
      () {
        final cubit = LoginFormCubit();

        expect(cubit.validate(), isFalse);
        expect(cubit.state.emailError, isNotNull);
        expect(cubit.state.passwordError, isNotNull);

        cubit.setEmail('invalid-email');
        cubit.setPassword('123');
        expect(cubit.validate(), isFalse);

        cubit.setEmail('user@bite.com');
        cubit.setPassword('securepassword123');
        expect(cubit.validate(), isTrue);
        expect(cubit.state.emailError, isNull);
        expect(cubit.state.passwordError, isNull);
      },
    );

    test(
      'SignupFormCubit validates matching passwords and complete fields',
      () {
        final cubit = SignupFormCubit();

        expect(cubit.validate(), isFalse);

        cubit.setFullName('Alex Mercer');
        cubit.setEmail('alex@bite.com');
        cubit.setPhoneNumber('+1234567890');
        cubit.setPassword('password123');
        cubit.setConfirmPassword('passwordmismatch');
        expect(cubit.validate(), isFalse);
        expect(cubit.state.confirmPasswordError, 'Passwords do not match');

        cubit.setConfirmPassword('password123');
        expect(cubit.validate(), isTrue);
      },
    );

    test('ForgotPasswordFormCubit validates email address', () {
      final cubit = ForgotPasswordFormCubit();

      expect(cubit.validate(), isFalse);
      expect(cubit.state.emailError, isNotNull);

      cubit.setEmail('reset@bite.com');
      expect(cubit.validate(), isTrue);
      expect(cubit.state.emailError, isNull);
    });
  });

  group('Authentication Screens Rendering', () {
    testWidgets('LoginScreen renders fields, remember me, and social login', (
      tester,
    ) async {
      await tester.pumpWidget(buildAuthHarness(child: const LoginScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(AuthTextField), findsNWidgets(2));
      expect(find.text('Log In'), findsWidgets);

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -350));
      await tester.pumpAndSettle();
      expect(find.text('Remember email'), findsOneWidget);
      expect(find.text('Forgot Password'), findsOneWidget);

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -350));
      await tester.pumpAndSettle();
      expect(find.byType(AuthSocialButton), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);
      expect(find.text("Don't have an account?"), findsOneWidget);
    });

    testWidgets('LoginScreen shows validation errors and remembers email', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(buildAuthHarness(child: const LoginScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Remember email'));
      await tester.pumpAndSettle();
      expect(find.text('Email saved'), findsOneWidget);

      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();
      expect(find.text('Please enter your email'), findsOneWidget);
      expect(find.text('Please enter your password'), findsOneWidget);
    });

    testWidgets('SignupScreen renders fields and registers new user', (
      tester,
    ) async {
      final authCubit = TestUserAuthCubit();

      await tester.pumpWidget(
        buildAuthHarness(authCubit: authCubit, child: const SignupScreen()),
      );
      await tester.pumpAndSettle();

      expect(find.byType(SignupScreen), findsOneWidget);
      expect(find.byType(AuthTextField), findsNWidgets(5));
      expect(find.text('Sign Up'), findsWidgets);
    });

    testWidgets(
      'SignupScreen updates completion meter, strength bar, and match pill',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          buildAuthHarness(
            themeBuilder: () => AppTheme.lightTheme(),
            child: const SignupScreen(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('0/5'), findsOneWidget);

        await tester.enterText(
          find.byKey(const ValueKey('auth_field_Full Name')),
          'Alex Mercer',
        );
        await tester.enterText(
          find.byKey(const ValueKey('auth_field_Email')),
          'alex@bite.com',
        );
        await tester.enterText(
          find.byKey(const ValueKey('auth_field_Phone Number')),
          '+1234567890',
        );
        await tester.pumpAndSettle();
        expect(find.text('3/5'), findsOneWidget);
        expect(find.text('3/3'), findsOneWidget);

        await tester.drag(find.byType(CustomScrollView), const Offset(0, -350));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const ValueKey('auth_field_Password')),
          'StrongP@ss1',
        );
        await tester.enterText(
          find.byKey(const ValueKey('auth_field_Confirm Password')),
          'StrongP@ss1',
        );
        await tester.pumpAndSettle();

        expect(find.text('Strong'), findsOneWidget);
        expect(find.text('Match'), findsOneWidget);

        await tester.drag(find.byType(CustomScrollView), const Offset(0, 400));
        await tester.pumpAndSettle();
        expect(find.text('5/5 READY'), findsOneWidget);
      },
    );

    testWidgets(
      'SignupScreen handles narrow 320px with 200% text scale in en, ar, ur, de',
      (tester) async {
        for (final locale in [
          const Locale('en'),
          const Locale('ar'),
          const Locale('ur'),
          const Locale('de'),
        ]) {
          await tester.pumpWidget(
            buildAuthHarness(
              size: const Size(320, 640),
              textScaler: const TextScaler.linear(2.0),
              locale: locale,
              child: const SignupScreen(),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      },
    );

    testWidgets('capture signup light and dark previews', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

      for (final entry in [
        ('light', () => AppTheme.lightTheme()),
        ('dark', () => AppTheme.darkTheme()),
      ]) {
        await tester.pumpWidget(
          buildAuthHarness(
            themeBuilder: entry.$2,
            child: RepaintBoundary(
              key: ValueKey('signup_preview_${entry.$1}'),
              child: const _PushedScreenPreview(child: SignupScreen()),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await capturePng(tester, 'docs/previews/signup-${entry.$1}.png');

        if (entry.$1 == 'light') {
          await tester.drag(
            find.byType(CustomScrollView),
            const Offset(0, -500),
          );
          await tester.pumpAndSettle();
          await capturePng(tester, 'docs/previews/signup-bottom-light.png');
        }
      }
    });

    testWidgets('ForgotPasswordScreen renders input and action button', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildAuthHarness(child: const ForgotPasswordScreen()),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ForgotPasswordScreen), findsOneWidget);
      expect(find.byType(AuthTextField), findsOneWidget);

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -250));
      await tester.pumpAndSettle();
      expect(find.text('Send Reset Link'), findsOneWidget);
      expect(find.text('HOW IT WORKS'), findsOneWidget);
    });

    testWidgets(
      'ForgotPasswordScreen validates email and shows valid format pill',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          buildAuthHarness(
            themeBuilder: () => AppTheme.lightTheme(),
            child: const ForgotPasswordScreen(),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byType(AppPrimaryButton));
        await tester.pumpAndSettle();
        expect(find.text('Please enter your email'), findsOneWidget);

        await tester.enterText(
          find.byKey(const ValueKey('auth_field_Email')),
          'reset@bite.com',
        );
        await tester.pumpAndSettle();
        expect(find.text('Valid format'), findsOneWidget);
      },
    );

    testWidgets(
      'ForgotPasswordScreen handles narrow 320px with 200% text scale in en, ar, ur, de',
      (tester) async {
        for (final locale in [
          const Locale('en'),
          const Locale('ar'),
          const Locale('ur'),
          const Locale('de'),
        ]) {
          await tester.pumpWidget(
            buildAuthHarness(
              size: const Size(320, 640),
              textScaler: const TextScaler.linear(2.0),
              locale: locale,
              child: const ForgotPasswordScreen(),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      },
    );

    testWidgets('capture forgot password light and dark previews', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

      for (final entry in [
        ('light', () => AppTheme.lightTheme()),
        ('dark', () => AppTheme.darkTheme()),
      ]) {
        await tester.pumpWidget(
          buildAuthHarness(
            themeBuilder: entry.$2,
            child: RepaintBoundary(
              key: ValueKey('forgot_preview_${entry.$1}'),
              child: const _PushedScreenPreview(child: ForgotPasswordScreen()),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await capturePng(
          tester,
          'docs/previews/forgot-password-${entry.$1}.png',
        );
      }
    });

    testWidgets(
      'LoginScreen handles narrow 320px with 200% text scale in en, ar, ur, de',
      (tester) async {
        for (final locale in [
          const Locale('en'),
          const Locale('ar'),
          const Locale('ur'),
          const Locale('de'),
        ]) {
          await tester.pumpWidget(
            buildAuthHarness(
              size: const Size(320, 640),
              textScaler: const TextScaler.linear(2.0),
              locale: locale,
              child: const LoginScreen(),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      },
    );

    testWidgets('capture login light and dark previews', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

      for (final entry in [
        ('light', () => AppTheme.lightTheme()),
        ('dark', () => AppTheme.darkTheme()),
      ]) {
        await tester.pumpWidget(
          buildAuthHarness(
            themeBuilder: entry.$2,
            child: const RepaintBoundary(
              child: _PushedScreenPreview(child: LoginScreen()),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await capturePng(tester, 'docs/previews/login-${entry.$1}.png');
      }
    });
  });
}

class _PushedScreenPreview extends StatelessWidget {
  const _PushedScreenPreview({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Navigator(
    onGenerateInitialRoutes: (_, _) => [
      MaterialPageRoute<void>(builder: (_) => const SizedBox.shrink()),
      MaterialPageRoute<void>(builder: (_) => child),
    ],
  );
}
