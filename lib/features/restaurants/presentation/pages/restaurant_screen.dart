import 'package:material_ui/material_ui.dart';
import 'package:bite_food_delivery/features/restaurants/presentation/sections/restaurant_header_section.dart';
import 'package:bite_food_delivery/features/restaurants/presentation/sections/restaurant_info_section.dart';
import 'package:bite_food_delivery/features/restaurants/presentation/sections/restaurant_service_section.dart';
import 'package:bite_food_delivery/features/restaurants/presentation/sections/restaurant_filter_section.dart';
import 'package:bite_food_delivery/features/restaurants/presentation/sections/restaurant_menu_section.dart';
import 'package:bite_food_delivery/features/restaurants/presentation/sections/restaurant_cart_section.dart';

class RestaurantScreen extends StatelessWidget {
  const RestaurantScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    extendBody: true,
    body: CustomScrollView(
      key: PageStorageKey('restaurant-detail'),
      physics: BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      slivers: [
        RestaurantHeaderSection(),
        RestaurantInfoSection(),
        RestaurantServiceSection(),
        RestaurantFilterSection(),
        RestaurantMenuSection(),
      ],
    ),
    bottomNavigationBar: RestaurantCartSection(),
  );
}
