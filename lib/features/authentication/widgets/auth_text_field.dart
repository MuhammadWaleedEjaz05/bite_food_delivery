import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AuthTextField extends StatefulWidget {
  final String label;
  final String? hintText;
  final String? initialValue;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final String? errorText;
  final bool isPassword;
  final bool isPasswordVisible;
  final VoidCallback? onTogglePassword;
  final TextInputType keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final Widget? prefixIcon;

  const AuthTextField({
    super.key,
    required this.label,
    this.hintText,
    this.initialValue,
    this.controller,
    this.onChanged,
    this.onFieldSubmitted,
    this.errorText,
    this.isPassword = false,
    this.isPasswordVisible = false,
    this.onTogglePassword,
    this.keyboardType = TextInputType.text,
    this.textInputAction,
    this.autofillHints,
    this.prefixIcon,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!mounted) return;
    if (_focused != _focusNode.hasFocus) {
      setState(() => _focused = _focusNode.hasFocus);
    }
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;

    final borderColor = hasError
        ? colors.error
        : _focused
        ? colors.primary
        : colors.outlineVariant.withValues(alpha: dark ? 0.34 : 0.42);

    final badgeBg = hasError
        ? colors.error.withValues(alpha: 0.14)
        : _focused
        ? colors.primary.withValues(alpha: 0.14)
        : colors.surfaceContainerHighest.withValues(alpha: dark ? 0.55 : 0.72);

    final badgeIconColor = hasError
        ? colors.error
        : _focused
        ? colors.primary
        : colors.onSurfaceVariant;

    final fieldFill = _focused
        ? (dark ? const Color(0xFF23232E) : colors.surface)
        : (dark
              ? const Color(0xFF1E1E28)
              : colors.surfaceContainerHighest.withValues(alpha: 0.38));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: AppText(
                widget.label,
                style: AppTextStyles.labelMedium(context).copyWith(
                  fontWeight: FontWeight.w800,
                  color: hasError
                      ? colors.error
                      : _focused
                      ? colors.primary
                      : colors.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        8.verticalSpace,
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: fieldFill,
            borderRadius: BorderRadius.circular(16).r,
            border: Border.all(
              color: borderColor,
              width: (_focused || hasError) ? 1.5 : 1.0,
            ),
            boxShadow: _focused
                ? [
                    BoxShadow(
                      color: (hasError ? colors.error : colors.primary)
                          .withValues(alpha: dark ? 0.22 : 0.14),
                      blurRadius: 12.r,
                      offset: Offset(0, 4.h),
                    ),
                  ]
                : null,
          ),
          child: TextFormField(
            key: ValueKey('auth_field_${widget.label}'),
            focusNode: _focusNode,
            controller: widget.controller,
            initialValue: widget.controller == null
                ? widget.initialValue
                : null,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onFieldSubmitted,
            obscureText: widget.isPassword && !widget.isPasswordVisible,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            autofillHints: widget.autofillHints,
            style: AppTextStyles.bodyMedium(
              context,
            ).copyWith(color: colors.onSurface, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: AppTextStyles.bodyMedium(context).copyWith(
                color: colors.onSurfaceVariant.withValues(alpha: 0.56),
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: widget.prefixIcon == null
                  ? null
                  : Padding(
                      padding: EdgeInsetsDirectional.only(start: 8.w, end: 6.w),
                      child: SizedBox(
                        width: 36.r,
                        height: 36.r,
                        child: Center(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            width: 36.r,
                            height: 36.r,
                            decoration: BoxDecoration(
                              color: badgeBg,
                              borderRadius: BorderRadius.circular(11).r,
                            ),
                            child: Center(
                              child: IconTheme(
                                data: IconThemeData(
                                  color: badgeIconColor,
                                  size: 18.r,
                                ),
                                child: widget.prefixIcon!,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
              prefixIconConstraints: BoxConstraints(
                minWidth: 50.r,
                minHeight: 44.r,
              ),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      onPressed: widget.onTogglePassword,
                      splashRadius: 20.r,
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        transitionBuilder: (child, anim) => RotationTransition(
                          turns: Tween<double>(
                            begin: 0.85,
                            end: 1.0,
                          ).animate(anim),
                          child: ScaleTransition(scale: anim, child: child),
                        ),
                        child: Icon(
                          widget.isPasswordVisible
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          key: ValueKey(widget.isPasswordVisible),
                          size: 19.r,
                          color: _focused
                              ? colors.primary
                              : colors.onSurfaceVariant,
                        ),
                      ),
                    )
                  : null,
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 15.h,
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topLeft,
          child: hasError
              ? Padding(
                  padding: EdgeInsets.only(top: 6.h, left: 4.w, right: 4.w),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline_rounded,
                        size: 13.r,
                        color: colors.error,
                      ),
                      5.horizontalSpace,
                      Expanded(
                        child: AppText(
                          widget.errorText!,
                          style: AppTextStyles.labelSmall(context).copyWith(
                            color: colors.error,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
