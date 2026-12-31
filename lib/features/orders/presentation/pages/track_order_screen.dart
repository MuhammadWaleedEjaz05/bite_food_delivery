import 'package:bite_food_delivery/features/orders/bloc/cubit/order_cubit.dart';
import 'package:bite_food_delivery/features/orders/presentation/sections/track_order_courier_section.dart';
import 'package:bite_food_delivery/features/orders/presentation/sections/track_order_details_section.dart';
import 'package:bite_food_delivery/features/orders/presentation/sections/track_order_header_section.dart';
import 'package:bite_food_delivery/features/orders/presentation/sections/track_order_map_section.dart';
import 'package:bite_food_delivery/features/orders/presentation/sections/track_order_status_section.dart';
import 'package:bite_food_delivery/features/orders/presentation/sections/track_order_timeline_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class TrackOrderScreen extends StatefulWidget {
  const TrackOrderScreen({super.key, this.orderId});

  final String? orderId;

  @override
  State<TrackOrderScreen> createState() => _TrackOrderScreenState();
}

class _TrackOrderScreenState extends State<TrackOrderScreen> {
  @override
  void initState() {
    super.initState();
    final requestedId = widget.orderId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cubit = context.read<OrderCubit>();
      if (requestedId != null && requestedId.isNotEmpty) {
        if (cubit.trackedOrder?.orderId != requestedId) {
          cubit.loadOrderById(requestedId);
        }
      } else {
        cubit.clearInspectedOrder();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          key: PageStorageKey('track_order'),
          physics: BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            TrackOrderHeaderSection(),
            TrackOrderStatusSection(),
            TrackOrderMapSection(),
            TrackOrderTimelineSection(),
            TrackOrderCourierSection(),
            TrackOrderDetailsSection(),
          ],
        ),
      ),
    );
  }
}
