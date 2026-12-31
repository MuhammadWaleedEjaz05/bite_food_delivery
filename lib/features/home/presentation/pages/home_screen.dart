import 'package:material_ui/material_ui.dart';
import 'package:bite_food_delivery/features/home/presentation/sections/home_header_section.dart';
import 'package:bite_food_delivery/features/home/presentation/sections/home_intro_section.dart';
import 'package:bite_food_delivery/features/home/presentation/sections/home_search_section.dart';
import 'package:bite_food_delivery/features/home/presentation/sections/home_spotlight_section.dart';
import 'package:bite_food_delivery/features/home/presentation/sections/home_categories_section.dart';
import 'package:bite_food_delivery/features/home/presentation/sections/home_restaurants_section.dart';
import 'package:bite_food_delivery/features/home/presentation/sections/home_refresh_section.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
  Widget build(BuildContext context) => Scaffold(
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
            key: const PageStorageKey('home'),
            controller: _scrollController,
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              HomeHeaderSection(scrollOffset: _scrollOffset),
              const HomeRefreshSection(),
              const HomeIntroSection(),
              const HomeSearchSection(),
              const HomeSpotlightSection(),
              const HomeCategoriesSection(),
              const HomeRestaurantsSection(),
            ],
          ),
        ),
      ],
    ),
  );
}
