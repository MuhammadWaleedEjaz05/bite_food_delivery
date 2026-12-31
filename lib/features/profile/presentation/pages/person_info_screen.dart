import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:bite_food_delivery/features/profile/presentation/sections/person_info_avatar_section.dart';
import 'package:bite_food_delivery/features/profile/presentation/sections/person_info_details_section.dart';
import 'package:bite_food_delivery/features/profile/presentation/sections/person_info_header_section.dart';
import 'package:material_ui/material_ui.dart';

class PersonInfoScreen extends StatefulWidget {
  const PersonInfoScreen({super.key});

  @override
  State<PersonInfoScreen> createState() => _PersonInfoScreenState();
}

class _PersonInfoScreenState extends State<PersonInfoScreen> {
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
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: HomeAmbientBackdrop(scrollOffset: _scrollOffset),
          ),
          SafeArea(
            child: CustomScrollView(
              key: const PageStorageKey('person_info_screen'),
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                PersonInfoHeaderSection(scrollOffset: _scrollOffset),
                const PersonInfoAvatarSection(),
                const PersonInfoDetailsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
