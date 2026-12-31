import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/domain/entity/order_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import '../sections/orders_activity_section.dart';
import '../sections/orders_header_section.dart';
import '../sections/orders_history_section.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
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
    final session = context.watch<UserAuthCubit>().state;
    final orderCubit = context.watch<OrderCubit>();
    final sessionUser = session.whenOrNull(loggedIn: (u) => u);
    final hasActive =
        sessionUser != null &&
        orderCubit.hasActiveOrder &&
        orderCubit.activeOrder?.userId == sessionUser.id;
    final accentColor =
        hasActive &&
            orderCubit.activeOrder?.orderStatus == OrderStatus.dispatched
        ? const Color(0xFF00C853)
        : null;

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: HomeAmbientBackdrop(
              scrollOffset: _scrollOffset,
              accentColor: accentColor,
            ),
          ),
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              key: const PageStorageKey('orders'),
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                OrdersHeaderSection(scrollOffset: _scrollOffset),
                const OrdersActivitySection(),
                const OrdersHistorySection(),
                const SliverToBoxAdapter(child: SizedBox(height: 112)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
