import 'package:bite_food_delivery/features/faq/presentation/sections/faq_accordion_section.dart';
import 'package:bite_food_delivery/features/faq/presentation/sections/faq_contact_section.dart';
import 'package:bite_food_delivery/features/faq/presentation/sections/faq_header_section.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:material_ui/material_ui.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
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
            child: HomeAmbientBackdrop(
              scrollOffset: _scrollOffset,
              accentColor: const Color(0xFF1E88E5),
            ),
          ),
          SafeArea(
            child: CustomScrollView(
              key: const PageStorageKey('faq_screen'),
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                FaqHeaderSection(scrollOffset: _scrollOffset),
                const FaqContactSection(),
                const FaqAccordionSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
