import 'package:bite_food_delivery/app/themes/text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:bite_food_delivery/features/addresses/domain/entity/address_entity.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_motion.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AddressCard extends StatelessWidget {
  final AddressEntity address;
  final bool isSelected;
  final VoidCallback onSelect;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const AddressCard({
    super.key,
    required this.address,
    required this.isSelected,
    required this.onSelect,
    required this.onEdit,
    required this.onDelete,
  });

  (IconData, Color) _visualForLabel(BuildContext context, String label) =>
      switch (label.toLowerCase()) {
        'home' => (Icons.home_rounded, context.appColors.primary),
        'work' => (Icons.work_rounded, const Color(0xFF5B5CE6)),
        _ => (Icons.location_on_rounded, const Color(0xFFE68A00)),
      };

  String _formatAddress() {
    final parts = [
      address.street,
      address.city,
      address.zipCode,
      address.country,
    ].where((part) => part.trim().isNotEmpty).toList();

    return parts.isEmpty ? 'Address not available' : parts.join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final (icon, accent) = _visualForLabel(context, address.label);

    return AppBouncingTap(
      onTap: onSelect,
      pressedScale: 0.98,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(24).r,
          border: Border.all(
            color: isSelected
                ? accent
                : dark
                ? Colors.white.withValues(alpha: 0.08)
                : colors.outlineVariant.withValues(alpha: 0.55),
            width: isSelected ? 1.8 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? accent.withValues(alpha: dark ? 0.18 : 0.10)
                  : Colors.black.withValues(alpha: dark ? 0.28 : 0.04),
              blurRadius: isSelected ? 18.r : 14.r,
              offset: Offset(0, 6.h),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44.r,
                  height: 44.r,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: dark ? 0.22 : 0.12),
                    borderRadius: BorderRadius.circular(14).r,
                  ),
                  child: Icon(icon, size: 22.r, color: accent),
                ),
                12.horizontalSpace,
                Expanded(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8.w,
                    runSpacing: 4.h,
                    children: [
                      AppText(
                        address.label,
                        style: AppTextStyles.titleMedium(context).copyWith(
                          fontWeight: FontWeight.w900,
                          color: isSelected ? accent : colors.onSurface,
                        ),
                      ),
                      if (isSelected)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 3.h,
                          ).r,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: dark ? 0.22 : 0.12),
                            borderRadius: BorderRadius.circular(10).r,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _SelectionPulseDot(color: accent),
                              5.horizontalSpace,
                              Flexible(
                                child: AppText(
                                  'Default',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.labelSmall(context)
                                      .copyWith(
                                        color: accent,
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w900,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                6.horizontalSpace,
                _MiniActionButton(
                  icon: Icons.edit_outlined,
                  color: colors.onSurfaceVariant,
                  bg: colors.surfaceContainerHighest.withValues(
                    alpha: dark ? 0.55 : 0.72,
                  ),
                  tooltip: 'Edit',
                  onTap: onEdit,
                ),
                6.horizontalSpace,
                _MiniActionButton(
                  icon: Icons.delete_outline_rounded,
                  color: colors.error,
                  bg: colors.error.withValues(alpha: dark ? 0.18 : 0.10),
                  tooltip: 'Delete',
                  onTap: onDelete,
                ),
              ],
            ),
            12.verticalSpace,
            Container(
              height: 1,
              color: colors.outlineVariant.withValues(
                alpha: dark ? 0.22 : 0.35,
              ),
            ),
            10.verticalSpace,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AppText(
                    _formatAddress(),
                    style: AppTextStyles.bodyMedium(
                      context,
                    ).copyWith(color: colors.onSurfaceVariant, height: 1.38),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                8.horizontalSpace,
                AnimatedScale(
                  scale: isSelected ? 1.0 : 0.85,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutBack,
                  child: Container(
                    width: 22.r,
                    height: 22.r,
                    decoration: BoxDecoration(
                      color: isSelected ? accent : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? accent
                            : colors.outlineVariant.withValues(alpha: 0.7),
                        width: 1.6,
                      ),
                    ),
                    child: isSelected
                        ? Icon(
                            Icons.check_rounded,
                            size: 13.r,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniActionButton extends StatelessWidget {
  const _MiniActionButton({
    required this.icon,
    required this.color,
    required this.bg,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final Color bg;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: tooltip,
    child: Tooltip(
      message: tooltip,
      child: AppBouncingTap(
        onTap: onTap,
        pressedScale: 0.88,
        child: Container(
          width: 34.r,
          height: 34.r,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(11).r,
          ),
          child: Icon(icon, size: 17.r, color: color),
        ),
      ),
    ),
  );
}

class _SelectionPulseDot extends StatefulWidget {
  const _SelectionPulseDot({required this.color});
  final Color color;

  @override
  State<_SelectionPulseDot> createState() => _SelectionPulseDotState();
}

class _SelectionPulseDotState extends State<_SelectionPulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _pulse.repeat(reverse: true);
    } else if (!run && _running) {
      _running = false;
      _pulse
        ..stop()
        ..value = 1.0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _pulse,
    builder: (context, _) => Transform.scale(
      scale: 0.78 + _pulse.value * 0.28,
      child: Container(
        width: 6.r,
        height: 6.r,
        decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
      ),
    ),
  );
}
