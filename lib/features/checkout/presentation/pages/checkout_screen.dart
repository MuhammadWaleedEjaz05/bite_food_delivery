import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:material_ui/material_ui.dart';
import '../sections/checkout_header_section.dart';
import '../sections/checkout_card_section.dart';
import '../sections/checkout_address_section.dart';
import '../sections/checkout_status_section.dart';
import '../sections/checkout_totals_section.dart';
import '../sections/checkout_action_section.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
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
            controller: _scrollController,
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              CheckoutHeaderSection(scrollOffset: _scrollOffset),
              const CheckoutAddressSection(),
              const CheckoutTotalsSection(),
              const CheckoutStatusSection(),
              const CheckoutCardSection(),
              const SliverToBoxAdapter(child: SizedBox(height: 132)),
            ],
          ),
        ),
      ],
    ),
    bottomNavigationBar: const CheckoutActionSection(),
  );
}
