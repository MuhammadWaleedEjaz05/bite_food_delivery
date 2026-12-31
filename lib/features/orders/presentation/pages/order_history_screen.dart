import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:bite_food_delivery/features/orders/presentation/sections/order_history_filter_section.dart';
import 'package:bite_food_delivery/features/orders/presentation/sections/order_history_header_section.dart';
import 'package:bite_food_delivery/features/orders/presentation/sections/order_history_list_section.dart';
import 'package:material_ui/material_ui.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier<double>(0.0);
  bool _showCompleted = false;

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
              key: const PageStorageKey('order_history'),
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                OrderHistoryHeaderSection(scrollOffset: _scrollOffset),
                OrderHistoryFilterSection(
                  showCompleted: _showCompleted,
                  onFilterChanged: (value) =>
                      setState(() => _showCompleted = value),
                ),
                OrderHistoryListSection(showCompleted: _showCompleted),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
