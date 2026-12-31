import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:bite_food_delivery/features/profile/presentation/sections/profile_account_menu_section.dart';
import 'package:bite_food_delivery/features/profile/presentation/sections/profile_header_section.dart';
import 'package:bite_food_delivery/features/profile/presentation/sections/profile_logout_section.dart';
import 'package:bite_food_delivery/features/profile/presentation/sections/profile_orders_menu_section.dart';
import 'package:bite_food_delivery/features/profile/presentation/sections/profile_support_menu_section.dart';
import 'package:bite_food_delivery/features/profile/presentation/sections/profile_user_card_section.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
    return Scaffold(
      extendBody: true,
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
              key: const PageStorageKey('profile_screen'),
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                ProfileHeaderSection(scrollOffset: _scrollOffset),
                const ProfileUserCardSection(),
                const ProfileAccountMenuSection(),
                const ProfileOrdersMenuSection(),
                const ProfileSupportMenuSection(),
                const ProfileLogoutSection(),
                const SliverToBoxAdapter(child: SizedBox(height: 112)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
