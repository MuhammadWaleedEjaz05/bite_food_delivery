import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/models/coordinates.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/cubit/address_editor_cubit.dart';
import 'package:bite_food_delivery/features/addresses/bloc/states/address_state.dart';
import 'package:bite_food_delivery/features/addresses/data/models/address_model.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/addresses/domain/repository/address_repository.dart';
import 'package:bite_food_delivery/features/addresses/domain/usecases/address_usecases.dart';
import 'package:dartz/dartz.dart';
import 'package:bite_food_delivery/features/addresses/presentation/pages/add_address_screen.dart';
import 'package:bite_food_delivery/features/addresses/presentation/pages/address_screen.dart';
import 'package:bite_food_delivery/features/addresses/presentation/pages/update_address_screen.dart';
import 'package:bite_food_delivery/features/addresses/presentation/widgets/address_card.dart';
import 'package:bite_food_delivery/features/addresses/presentation/widgets/address_selector_modal.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/test_doubles.dart';

class _FailingAddressRepository implements AddressRepository {
  @override
  Future<Either<Failures, (List<AddressEntity>, AddressEntity?)>>
  loadAddresses() async => const Right(([], null));
  @override
  Future<Either<Failures, Unit>> selectAddress(AddressEntity a) async =>
      const Right(unit);
  @override
  Future<Either<Failures, Unit>> saveAddress(AddressEntity a) async =>
      const Left(DatabaseFailure('write denied'));
  @override
  Future<Either<Failures, Unit>> deleteAddress(String id) async =>
      const Right(unit);
}

class FakeAddressCubit extends AddressCubit {
  final List<AddressEntity> items;
  AddressEntity? selected;

  FakeAddressCubit._(StubAddressRepository repo, this.items, this.selected)
    : super(
        getAddresses: GetAddressesUsecase(repo),
        selectAddress: SelectAddressUsecase(repo),
        saveAddress: SaveAddressUsecase(repo),
        deleteAddress: DeleteAddressUsecase(repo),
      ) {
    emit(AddressState.loaded(addresses: items, selectedAddress: selected));
  }

  factory FakeAddressCubit({
    List<AddressEntity> items = const [],
    AddressEntity? selected,
  }) => FakeAddressCubit._(StubAddressRepository(), items, selected);

  @override
  Future<void> selectAddress(AddressEntity address) async {
    selected = address;
    emit(AddressState.loaded(addresses: items, selectedAddress: address));
  }

  @override
  Future<void> deleteAddress(String addressID) async {
    items.removeWhere((a) => a.addressID == addressID);
    emit(AddressState.loaded(addresses: items, selectedAddress: selected));
  }
}

const sampleAddress = AddressEntity(
  addressID: 'addr-1',
  userID: 'user-1',
  label: 'Home',
  street: '742 Evergreen Terrace',
  city: 'Springfield',
  zipCode: '12345',
  country: 'United States',
  location: Coordinates(44.0582, -123.0868),
);

Future<void> pumpAddressScreen(
  WidgetTester tester, {
  List<AddressEntity> addresses = const [sampleAddress],
  String locale = 'en',
  double scale = 1,
  double width = 375,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = Size(width, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final cubit = FakeAddressCubit(
    items: List.of(addresses),
    selected: addresses.firstOrNull,
  );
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
          home: const AddressScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform_views, (call) async {
          if (call.method == 'create') return 0;
          if (call.method == 'resize') {
            return const <String, dynamic>{'width': 0.0, 'height': 0.0};
          }
          return null;
        });
  });

  test('AddressEntity serialization and copyWith', () {
    final json = AddressModel.fromEntity(sampleAddress).toJson();
    expect(json['id'], 'addr-1');
    expect(json['label'], 'Home');
    expect(json['street'], '742 Evergreen Terrace');
    expect(json['location']['latitude'], 44.0582);

    final fromJson = AddressModel.fromJson(json).toEntity();
    expect(fromJson.addressID, 'addr-1');
    expect(fromJson.city, 'Springfield');
    expect(fromJson.location?.latitude, 44.0582);

    final copied = sampleAddress.copyWith(label: 'Work', city: 'Shelbyville');
    expect(copied.label, 'Work');
    expect(copied.city, 'Shelbyville');
    expect(copied.street, '742 Evergreen Terrace');
  });

  test('AddressEditorCubit validation and field updates', () {
    final cubit = AddressEditorCubit();
    addTearDown(cubit.close);

    expect(cubit.state.isValid, isFalse);
    cubit.setStreet('123 Main St');
    cubit.setCity('Metropolis');
    cubit.setCountry('USA');
    expect(cubit.state.isValid, isTrue);

    cubit.setLabel('Work');
    expect(cubit.state.label, 'Work');

    cubit.updateFromLocationPick(
      latitude: 40.7128,
      longitude: -74.0060,
      city: 'New York',
    );
    expect(cubit.state.city, 'New York');
    expect(cubit.state.location?.latitude, 40.7128);
  });

  test('AddressEditorCubit reports failure instead of false success', () async {
    final addressCubit = buildTestAddressCubit(
      repository: _FailingAddressRepository(),
    );
    final editor = AddressEditorCubit(initialAddress: sampleAddress);
    addTearDown(addressCubit.close);
    addTearDown(editor.close);

    await editor.save(addressCubit: addressCubit, userId: 'user-1');
    expect(editor.state.isSaved, isFalse);
    expect(editor.state.errorMessage, 'write denied');
  });

  testWidgets('showAddressSelectorModal shows sign-in prompt for guests', (
    tester,
  ) async {
    final cubit = buildTestAddressCubit();
    addTearDown(cubit.close);

    await tester.pumpWidget(
      BlocProvider<AddressCubit>.value(
        value: cubit,
        child: ScreenUtilInit(
          designSize: const Size(375, 812),
          builder: (_, _) => MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (context) => TextButton(
                  onPressed: () => showAddressSelectorModal(context),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Please Sign In to Continue'), findsOneWidget);
  });

  testWidgets('AddressScreen displays addresses and handles selection', (
    tester,
  ) async {
    await pumpAddressScreen(tester, addresses: [sampleAddress]);
    expect(find.byType(AddressCard), findsOneWidget);
    expect(
      find.text('742 Evergreen Terrace, Springfield, 12345, United States'),
      findsOneWidget,
    );
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Add Address'), findsOneWidget);
  });

  testWidgets('AddressScreen displays empty state when no addresses exist', (
    tester,
  ) async {
    await pumpAddressScreen(tester, addresses: []);
    expect(find.byType(AddressCard), findsNothing);
    expect(find.text('No addresses found'), findsOneWidget);
  });

  for (final locale in ['en', 'ar', 'ur', 'de']) {
    testWidgets('AddressScreen supports narrow 200% text in $locale', (
      tester,
    ) async {
      await pumpAddressScreen(
        tester,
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

  testWidgets(
    'AddAddressScreen and UpdateAddressScreen compose with 3-tier structure',
    (tester) async {
      await tester.pumpWidget(
        BlocProvider<AddressCubit>(
          create: (_) => FakeAddressCubit(),
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (_, _) => const MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: AddAddressScreen(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(AddAddressScreen), findsOneWidget);
      expect(find.text('Street'), findsOneWidget);
      expect(find.text('City'), findsOneWidget);
      expect(find.text('Country'), findsOneWidget);
      expect(find.text('Save Address'), findsOneWidget);

      await tester.pumpWidget(
        BlocProvider<AddressCubit>(
          create: (_) => FakeAddressCubit(),
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (_, _) => const MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: UpdateAddressScreen(address: sampleAddress),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(UpdateAddressScreen), findsOneWidget);
      expect(find.text('Update Address'), findsWidgets);
    },
  );

  for (final brightness in Brightness.values) {
    testWidgets('capture ${brightness.name} address preview', (tester) async {
      final loader = FontLoader('Sen')
        ..addFont(rootBundle.load('assets/fonts/Sen.ttf'));
      await loader.load();
      final icons = FontLoader('MaterialIcons')
        ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
      await icons.load();
      await pumpAddressScreen(tester, brightness: brightness);
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('docs/previews/address-${brightness.name}.png');
        file.parent.createSync(recursive: true);
        file.writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      expect(tester.takeException(), isNull);
    });
  }
}
