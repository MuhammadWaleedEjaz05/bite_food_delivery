import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';

/// Owns only editing state; search/filter decisions live in the feature Cubit.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    super.key,
    required this.value,
    required this.hint,
    required this.onChanged,
    required this.onSubmitted,
    required this.clearLabel,
  });
  final String value, hint, clearLabel;
  final ValueChanged<String> onChanged, onSubmitted;
  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  late final TextEditingController controller = TextEditingController(
    text: widget.value,
  );
  final FocusNode _focusNode = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (_focused != _focusNode.hasFocus) {
      setState(() => _focused = _focusNode.hasFocus);
    }
  }

  @override
  void didUpdateWidget(covariant AppSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (controller.text != widget.value) {
      controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.appColors;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24).r,
        border: Border.all(
          color: _focused
              ? colors.primary.withValues(alpha: 0.75)
              : colors.outlineVariant.withValues(alpha: dark ? 0.35 : 0.55),
          width: _focused ? 1.4 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: _focused
                ? colors.primary.withValues(alpha: dark ? 0.22 : 0.14)
                : Colors.black.withValues(alpha: dark ? 0.26 : 0.05),
            blurRadius: _focused ? 18.r : 14.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        focusNode: _focusNode,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        textInputAction: TextInputAction.search,
        onTapOutside: (_) => FocusScope.of(context).unfocus(),
        style: AppTextStyles.bodyMedium(
          context,
        ).copyWith(fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: AppTextStyles.bodyMedium(
            context,
          ).copyWith(color: colors.onSurfaceVariant),
          filled: false,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14.w,
            vertical: 14.h,
          ).r,
          prefixIcon: Padding(
            padding: EdgeInsetsDirectional.only(start: 8.r, end: 6.r),
            child: Container(
              width: 34.r,
              height: 34.r,
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: dark ? 0.20 : 0.11),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_rounded,
                size: 18.r,
                color: colors.primary,
              ),
            ),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: 48.r,
            minHeight: 34.r,
          ),
          suffixIcon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            transitionBuilder: (child, anim) => ScaleTransition(
              scale: anim,
              child: FadeTransition(opacity: anim, child: child),
            ),
            child: widget.value.isEmpty
                ? const SizedBox.shrink(key: ValueKey('empty'))
                : IconButton(
                    key: const ValueKey('clear'),
                    tooltip: widget.clearLabel,
                    onPressed: () => widget.onChanged(''),
                    icon: Icon(
                      Icons.close_rounded,
                      size: 19.r,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
      ),
    );
  }
}
