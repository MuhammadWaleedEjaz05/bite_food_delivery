import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_bouncing_tap.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class FaqTile extends StatefulWidget {
  final String question;
  final String answer;
  final Color? accentColor;
  final IconData? leadingIcon;

  const FaqTile({
    super.key,
    required this.question,
    required this.answer,
    this.accentColor,
    this.leadingIcon,
  });

  @override
  State<FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends State<FaqTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = widget.accentColor ?? colors.primary;

    return AppBouncingTap(
      onTap: () => setState(() => _isExpanded = !_isExpanded),
      pressedScale: 0.985,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.all(15.r),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(22).r,
          border: Border.all(
            color: _isExpanded
                ? accent.withValues(alpha: dark ? 0.42 : 0.34)
                : (dark
                      ? Colors.white.withValues(alpha: 0.08)
                      : colors.outlineVariant.withValues(alpha: 0.5)),
            width: _isExpanded ? 1.3 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: _isExpanded
                  ? accent.withValues(alpha: dark ? 0.14 : 0.08)
                  : Colors.black.withValues(alpha: dark ? 0.24 : 0.035),
              blurRadius: _isExpanded ? 16.r : 12.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    color: accent.withValues(
                      alpha: _isExpanded
                          ? (dark ? 0.28 : 0.16)
                          : (dark ? 0.18 : 0.10),
                    ),
                    borderRadius: BorderRadius.circular(12).r,
                  ),
                  child: Icon(
                    widget.leadingIcon ?? Icons.question_mark_rounded,
                    size: 18.r,
                    color: accent,
                  ),
                ),
                12.horizontalSpace,
                Expanded(
                  child: AppText(
                    widget.question,
                    style: AppTextStyles.bodyMedium(
                      context,
                    ).copyWith(fontWeight: FontWeight.w800, height: 1.3),
                  ),
                ),
                8.horizontalSpace,
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 28.r,
                  height: 28.r,
                  decoration: BoxDecoration(
                    color: _isExpanded
                        ? accent.withValues(alpha: dark ? 0.25 : 0.14)
                        : colors.surfaceContainerHighest.withValues(
                            alpha: dark ? 0.45 : 0.65,
                          ),
                    shape: BoxShape.circle,
                  ),
                  child: AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0.0,
                    duration: const Duration(milliseconds: 240),
                    curve: Curves.easeOutBack,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: _isExpanded ? accent : colors.onSurfaceVariant,
                      size: 19.r,
                    ),
                  ),
                ),
              ],
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox(width: double.infinity),
              secondChild: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  12.verticalSpace,
                  Divider(
                    color: colors.outlineVariant.withValues(
                      alpha: dark ? 0.25 : 0.45,
                    ),
                    height: 1,
                  ),
                  12.verticalSpace,
                  AppText(
                    widget.answer,
                    style: AppTextStyles.bodySmall(
                      context,
                    ).copyWith(color: colors.onSurfaceVariant, height: 1.48),
                  ),
                ],
              ),
              crossFadeState: _isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 240),
              sizeCurve: Curves.easeOutCubic,
            ),
          ],
        ),
      ),
    );
  }
}
