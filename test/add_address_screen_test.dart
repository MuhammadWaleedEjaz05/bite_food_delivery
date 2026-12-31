import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_state.dart';
import 'package:bite_food_delivery/features/addresses/domain/usecases/address_usecases.dart';
import 'package:bite_food_delivery/features/addresses/presentation/pages/add_address_screen.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'support/test_doubles.dart';

class _StubAddressCubit extends AddressCubit {
  _StubAddressCubit._(StubAddressRepository repo)
    : super(
        getAddresses: GetAddressesUsecase(repo),
        selectAddress: SelectAddressUsecase(repo),
        saveAddress: SaveAddressUsecase(repo),
        deleteAddress: DeleteAddressUsecase(repo),
      ) {
    emit(const AddressState.loaded(addresses: [], selectedAddress: null));
  }
  factory _StubAddressCubit() => _StubAddressCubit._(StubAddressRepository());
}

Future<void> _pumpAddAddress(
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

  final cubit = _StubAddressCubit();
  addTearDown(cubit.close);

  await tester.pumpWidget(
    BlocProvider<AddressCubit>.value(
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
          home: const AddAddressScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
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
        case 'resize':
          return const <String, dynamic>{'width': 0.0, 'height': 0.0};
        default:
          return null;
      }
    });
    for (var i = 0; i < 40; i++) {
      messenger.setMockMethodCallHandler(
        MethodChannel('plugins.flutter.io/google_maps_$i'),
        (_) async => null,
      );
    }
  });

  for (final locale in ['en', 'ar', 'ur', 'de']) {
    testWidgets('AddAddressScreen narrow 200% text in $locale', (tester) async {
      await _pumpAddAddress(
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
    testWidgets('capture add-address ${brightness.name} preview', (
      tester,
    ) async {
      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

      await _pumpAddAddress(tester, brightness: brightness);
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('docs/previews/add-address-${brightness.name}.png');
        file.parent.createSync(recursive: true);
        file.writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      expect(tester.takeException(), isNull);
    });
  }
}
