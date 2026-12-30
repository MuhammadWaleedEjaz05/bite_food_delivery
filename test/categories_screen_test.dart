import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/app/theme/app_theme.dart';
import 'package:bite_food_delivery/features/categories/bloc/categories_cubit.dart';
import 'package:bite_food_delivery/features/categories/models/category_model.dart';
import 'package:bite_food_delivery/features/categories/pages/all_category_screen.dart';
import 'package:bite_food_delivery/features/categories/widgets/category_bento_card.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/restaurants_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'catalog_state_test.dart' as fixtures;

const _sampleCategories = [
  CategoryModel(categoryID: 'c1', categoryName: 'Chinese', categoryImage: ''),
  CategoryModel(categoryID: 'c2', categoryName: 'Desserts', categoryImage: ''),
  CategoryModel(categoryID: 'c3', categoryName: 'Fast Food', categoryImage: ''),
  CategoryModel(categoryID: 'c4', categoryName: 'Drinks', categoryImage: ''),
  CategoryModel(categoryID: 'c5', categoryName: 'Pakistani', categoryImage: ''),
];

Future<void> _pumpCategories(
  WidgetTester tester, {
  List<CategoryModel> categories = _sampleCategories,
  bool fails = false,
  double width = 375,
  double height = 812,
  double scale = 1,
  String locale = 'en',
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final catCubit = CategoriesCubit(
    fixtures.FakeCategories()
      ..items = categories
      ..fails = fails,
  );
  final restCubit = RestaurantsCubit(
    fixtures.FakeRestaurants()..items = [fixtures.restaurant],
  );
  addTearDown(catCubit.close);
  addTearDown(restCubit.close);
  await catCubit.loadCategories();
  await restCubit.loadRestaurants();

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider.value(value: catCubit),
        BlocProvider.value(value: restCubit),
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
          home: const AllCategoryScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('renders 5 categories as full bento gallery with zero errors', (
    tester,
  ) async {
    await _pumpCategories(tester);
    expect(find.byType(CategoryBentoCard), findsNWidgets(5));
    expect(find.text('Chinese'), findsOneWidget);
    expect(find.text('Desserts'), findsOneWidget);
    expect(find.text('Fast Food'), findsOneWidget);
    expect(find.text('Drinks'), findsOneWidget);
    expect(find.text('Pakistani'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('search filters cuisines live and clear restores all', (
    tester,
  ) async {
    await _pumpCategories(tester);
    await tester.enterText(find.byType(TextField), 'pak');
    await tester.pumpAndSettle();
    expect(find.byType(CategoryBentoCard), findsOneWidget);
    expect(find.text('Pakistani'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.byType(CategoryBentoCard), findsNothing);
    expect(find.text('Reset filters'), findsOneWidget);

    await tester.tap(find.text('Reset filters'));
    await tester.pumpAndSettle();
    expect(find.byType(CategoryBentoCard), findsNWidgets(5));
    expect(tester.takeException(), isNull);
  });

  for (final locale in ['en', 'ar', 'ur', 'de']) {
    testWidgets('fits narrow 320px with 200% text in $locale', (tester) async {
      await _pumpCategories(
        tester,
        width: 320,
        scale: 2,
        locale: locale,
        brightness: Brightness.dark,
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  for (final brightness in Brightness.values) {
    testWidgets('capture categories ${brightness.name}', (tester) async {
      await (FontLoader(
        'Sen',
      )..addFont(rootBundle.load('assets/fonts/Sen.ttf'))).load();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
      await _pumpCategories(tester, brightness: brightness);
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File(
          'docs/previews/categories-${brightness.name}.png',
        ).writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      expect(tester.takeException(), isNull);
    });
  }
}
