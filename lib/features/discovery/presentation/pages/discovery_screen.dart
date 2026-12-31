import 'package:bite_food_delivery/features/discovery/bloc/cubit/discovery_cubit.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_refresh_section.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:bite_food_delivery/widgets/category_visuals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_header_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_search_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_filters_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_recent_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_status_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_restaurants_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_foods_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_more_section.dart';

class DiscoveryScreen extends StatefulWidget {
  const DiscoveryScreen({super.key});

  @override
  State<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends State<DiscoveryScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier<double>(0.0);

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

  @override
  Widget build(BuildContext context) {
    final category = context.select<DiscoveryCubit, String>(
      (c) => c.state.category,
    );
    final accent = category.isNotEmpty
        ? categoryVisualFor(category).accent
        : null;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: HomeAmbientBackdrop(
              scrollOffset: _scrollOffset,
              accentColor: accent,
            ),
          ),
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              key: const PageStorageKey('discovery'),
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                DiscoveryHeaderSection(
                  savedOnly: false,
                  scrollOffset: _scrollOffset,
                ),
                const DiscoveryRefreshSection(),
                const DiscoverySearchSection(),
                const DiscoveryFiltersSection(),
                const DiscoveryRecentSection(),
                const DiscoveryStatusSection(savedOnly: false),
                const DiscoveryRestaurantsSection(savedOnly: false),
                const DiscoveryFoodsSection(savedOnly: false),
                const DiscoveryMoreSection(savedOnly: false),
                const SliverToBoxAdapter(child: SizedBox(height: 92)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
