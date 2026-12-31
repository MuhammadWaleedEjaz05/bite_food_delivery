import 'package:bite_food_delivery/core/extensions/responsive_extensions.dart';
import 'package:bite_food_delivery/features/categories/bloc/cubit/categories_cubit.dart';
import 'package:bite_food_delivery/features/categories/bloc/states/categories_state.dart';
import 'package:bite_food_delivery/features/categories/presentation/sections/all_category_grid_section.dart';
import 'package:bite_food_delivery/features/categories/presentation/sections/all_category_header_section.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/restaurants/bloc/cubit/restaurants_cubit.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_search_field.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllCategoryScreen extends StatefulWidget {
  const AllCategoryScreen({super.key});

  @override
  State<AllCategoryScreen> createState() => _AllCategoryScreenState();
}

class _AllCategoryScreenState extends State<AllCategoryScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier<double>(0.0);
  String _query = '';

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final next = _scrollController.offset.clamp(0.0, 600.0);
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

  int? _visibleCount(CategoriesState state) {
    return state.whenOrNull(
      loaded: (categories, _, _) {
        final q = _query.trim().toLowerCase();
        if (q.isEmpty) return categories.length;
        return categories.where((cat) {
          final name = cat.categoryName.toLowerCase();
          return name.contains(q) ||
              (name == 'deserts' && 'desserts'.contains(q));
        }).length;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final catState = context.watch<CategoriesCubit>().state;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: HomeAmbientBackdrop(scrollOffset: _scrollOffset),
          ),
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              key: const PageStorageKey('all_category_screen'),
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                AllCategoryHeaderSection(
                  scrollOffset: _scrollOffset,
                  visibleCount: _visibleCount(catState),
                ),
                CupertinoSliverRefreshControl(
                  onRefresh: () async {
                    final futures = <Future<void>>[
                      context.read<CategoriesCubit>().loadCategories(),
                    ];
                    try {
                      futures.add(
                        context.read<RestaurantsCubit>().loadRestaurants(),
                      );
                    } catch (_) {}
                    await Future.wait(futures);
                  },
                ),
                SliverPadding(
                  padding: context.contentInsets(top: 6, bottom: 10),
                  sliver: SliverToBoxAdapter(
                    child: HomeHeroEntrance(
                      delayFraction: 0.03,
                      offsetY: 14,
                      child: AppSearchField(
                        value: _query,
                        hint: 'Filter cuisines...',
                        clearLabel: t.clearAll,
                        onChanged: (value) => setState(() => _query = value),
                        onSubmitted: (value) => setState(() => _query = value),
                      ),
                    ),
                  ),
                ),
                AllCategoryGridSection(
                  query: _query,
                  onClearQuery: () => setState(() => _query = ''),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
