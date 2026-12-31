import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bite_food_delivery/features/food_items/presentation/sections/food_header_section.dart';
import 'package:bite_food_delivery/features/food_items/presentation/sections/food_info_section.dart';
import 'package:bite_food_delivery/features/food_items/presentation/sections/food_size_section.dart';
import 'package:bite_food_delivery/features/food_items/presentation/sections/food_flavor_section.dart';
import 'package:bite_food_delivery/features/food_items/presentation/sections/food_purchase_section.dart';

class FoodItemScreen extends StatelessWidget {
  const FoodItemScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    extendBody: true,
    body: CustomScrollView(
      key: const PageStorageKey('food_item-detail'),
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        const FoodHeaderSection(),
        const FoodInfoSection(),
        const FoodSizeSection(),
        const FoodFlavorSection(),
        SliverToBoxAdapter(child: 120.verticalSpace),
      ],
    ),
    bottomNavigationBar: const FoodPurchaseSection(),
  );
}
