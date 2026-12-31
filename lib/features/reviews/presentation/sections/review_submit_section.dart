import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/rating_and_review_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/review_editor_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/states/review_editor_state.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ReviewSubmitSection extends StatelessWidget {
  final OrderEntity order;

  const ReviewSubmitSection({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final editorCubit = context.read<ReviewEditorCubit>();
    final reviewsCubit = context.read<RatingAndReviewCubit>();
    final restaurantsCubit = context.read<RestaurantsCubit>();

    return SliverPadding(
      padding: context.contentInsets(bottom: 32),
      sliver: SliverToBoxAdapter(
        child: HomeHeroEntrance(
          delayFraction: 0.28,
          offsetY: 16,
          child: BlocConsumer<ReviewEditorCubit, ReviewEditorState>(
            listener: (context, state) {
              if (state.isSuccess) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(t.reviewSubmitted)));
                AppNavigation.back(context);
              } else if (state.errorMessage != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
              }
            },
            builder: (context, state) => HomeShimmerSweep(
              radius: 26,
              intensity: 0.34,
              child: AppPrimaryButton(
                label: t.submitReview,
                busy: state.isSubmitting,
                borderRadius: 26,
                onTap: state.isSubmitting
                    ? null
                    : () => editorCubit.submit(
                        order: order,
                        reviewsCubit: reviewsCubit,
                        restaurantsCubit: restaurantsCubit,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
