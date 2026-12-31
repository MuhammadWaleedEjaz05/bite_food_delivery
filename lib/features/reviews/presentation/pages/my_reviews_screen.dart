import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:bite_food_delivery/features/reviews/bloc/cubit/rating_and_review_cubit.dart';
import 'package:bite_food_delivery/features/reviews/presentation/sections/my_reviews_header_section.dart';
import 'package:bite_food_delivery/features/reviews/presentation/sections/my_reviews_list_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class MyReviewsScreen extends StatefulWidget {
  final RatingAndReviewCubit? reviewsCubit;

  const MyReviewsScreen({super.key, this.reviewsCubit});

  @override
  State<MyReviewsScreen> createState() => _MyReviewsScreenState();
}

class _MyReviewsScreenState extends State<MyReviewsScreen> {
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
    final pageBody = Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: HomeAmbientBackdrop(
              scrollOffset: _scrollOffset,
              accentColor: const Color(0xFF009688),
            ),
          ),
          SafeArea(
            child: CustomScrollView(
              key: const PageStorageKey('my_reviews_screen'),
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                MyReviewsHeaderSection(scrollOffset: _scrollOffset),
                const MyReviewsListSection(),
              ],
            ),
          ),
        ],
      ),
    );

    if (widget.reviewsCubit != null) {
      return BlocProvider<RatingAndReviewCubit>.value(
        value: widget.reviewsCubit!,
        child: pageBody,
      );
    }

    return BlocProvider<RatingAndReviewCubit>(
      create: (_) => Di.sl<RatingAndReviewCubit>()..init(),
      child: pageBody,
    );
  }
}
