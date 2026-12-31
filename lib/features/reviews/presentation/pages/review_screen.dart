import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:bite_food_delivery/features/payments/domain/entity/credit_card_entity.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/rating_and_review_cubit.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/review_editor_cubit.dart';
import 'package:bite_food_delivery/features/reviews/presentation/sections/review_comment_section.dart';
import 'package:bite_food_delivery/features/reviews/presentation/sections/review_header_section.dart';
import 'package:bite_food_delivery/features/reviews/presentation/sections/review_stars_section.dart';
import 'package:bite_food_delivery/features/reviews/presentation/sections/review_submit_section.dart';
import 'package:bite_food_delivery/features/reviews/presentation/sections/review_target_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ReviewScreen extends StatefulWidget {
  final OrderEntity? order;
  final RatingAndReviewCubit? reviewsCubit;

  const ReviewScreen({super.key, this.order, this.reviewsCubit});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier<double>(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final next = _scrollController.offset.clamp(0.0, 500.0);
    if ((next - _scrollOffset.value).abs() > 0.5) {
      _scrollOffset.value = next;
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveOrder =
        widget.order ??
        ModalRoute.of(context)?.settings.arguments as OrderEntity? ??
        OrderEntity(
          orderId: 'preview-order',
          userId: 'preview-user',
          restaurantId: '1',
          cartID: 'preview-cart',
          totalPrice: 0.0,
          deliveryAddressId: 'preview-addr',
          paymentMethod: CreditCardType.onCash,
          orderPlacedAt: DateTime.now(),
          orderStatus: OrderStatus.delivered,
          isPaid: true,
        );

    final pageBody = Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: HomeAmbientBackdrop(
              scrollOffset: _scrollOffset,
              accentColor: const Color(0xFFFFB300),
            ),
          ),
          SafeArea(
            child: CustomScrollView(
              key: const PageStorageKey('review_screen'),
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                ReviewHeaderSection(scrollOffset: _scrollOffset),
                ReviewTargetSection(order: effectiveOrder),
                const ReviewStarsSection(),
                const ReviewCommentSection(),
                ReviewSubmitSection(order: effectiveOrder),
              ],
            ),
          ),
        ],
      ),
    );

    return MultiBlocProvider(
      providers: [
        if (widget.reviewsCubit != null)
          BlocProvider<RatingAndReviewCubit>.value(value: widget.reviewsCubit!)
        else
          BlocProvider<RatingAndReviewCubit>(
            create: (_) => Di.sl<RatingAndReviewCubit>(),
          ),
        BlocProvider<ReviewEditorCubit>(create: (_) => ReviewEditorCubit()),
      ],
      child: pageBody,
    );
  }
}
