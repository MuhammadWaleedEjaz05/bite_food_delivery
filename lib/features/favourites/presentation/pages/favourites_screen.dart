import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_refresh_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_header_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_search_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_filters_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_recent_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_status_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_restaurants_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_foods_section.dart';
import 'package:bite_food_delivery/features/discovery/presentation/sections/discovery_more_section.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(
    body: SafeArea(
      child: CustomScrollView(
        key: PageStorageKey('favourites'),
        physics: BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          DiscoveryHeaderSection(savedOnly: true),
          DiscoveryRefreshSection(),
          DiscoverySearchSection(),
          DiscoveryFiltersSection(),
          DiscoveryRecentSection(),
          DiscoveryStatusSection(savedOnly: true),
          DiscoveryRestaurantsSection(savedOnly: true),
          DiscoveryFoodsSection(savedOnly: true),
          DiscoveryMoreSection(savedOnly: true),
        ],
      ),
    ),
  );
}
