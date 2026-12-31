import 'dart:io';
import 'dart:ui' as ui;
import 'package:bite_food_delivery/app/constants/app_localizations_delegates.dart';
import 'package:bite_food_delivery/app/themes/app_theme.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/rating_and_review_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/states/rating_and_review_state.dart';
import 'package:bite_food_delivery/features/reviews/domain/usecases/review_usecases.dart';
import 'package:bite_food_delivery/features/reviews/presentation/pages/my_reviews_screen.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'catalog_state_test.dart' as fixtures;
import 'support/test_doubles.dart';

class _EmptyReviewsCubit extends RatingAndReviewCubit {
  _EmptyReviewsCubit._(StubReviewRepository repo)
    : super(
        fetchReviews: FetchReviewsUsecase(repo),
        submitReview: SubmitReviewUsecase(repo),
        currentUserId: () => repo.currentUserId,
      ) {
    emit(const RatingAndReviewState.loaded([]));
  }
  factory _EmptyReviewsCubit() => _EmptyReviewsCubit._(StubReviewRepository());
  @override
  void init() {}
}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('capture my-reviews empty ${brightness.name}', (tester) async {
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

      final rCubit = _EmptyReviewsCubit();
      final restaurants = buildTestRestaurantsCubit(
        fixtures.FakeRestaurants()..items = [fixtures.restaurant],
      );
      addTearDown(rCubit.close);
      addTearDown(restaurants.close);

      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<RatingAndReviewCubit>.value(value: rCubit),
            BlocProvider<RestaurantsCubit>.value(value: restaurants),
          ],
          child: ScreenUtilInit(
            designSize: const Size(375, 812),
            minTextAdapt: true,
            builder: (_, _) => MaterialApp(
              theme: AppTheme.build(brightness: brightness),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: MyReviewsScreen(reviewsCubit: rCubit),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary).first,
      );
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File(
          'docs/previews/my-reviews-empty-${brightness.name}.png',
        ).writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      expect(tester.takeException(), isNull);
    });
  }
}
