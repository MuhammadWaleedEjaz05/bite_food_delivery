import 'package:bite_food_delivery/core/extensions/theme_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? initialValue;
  final String? hintText;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final bool? autoFocus;
  final bool? autoCorrect;
  final bool? enableSuggestions;
  final bool? isPassword;
  final bool? isObscure;
  final int? maxLines;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? contentPadding;
  final AutovalidateMode? autovalidateMode;
  final String? Function(String? value)? validator;
  final void Function(String value)? onSubmitted;
  final void Function(String value)? onChanged;

  const CustomTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.hintText,
    this.focusNode,
    this.keyboardType,
    this.readOnly,
    this.autoFocus,
    this.enableSuggestions,
    this.autoCorrect,
    this.isPassword,
    this.isObscure,
    this.maxLines,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.margin,
    this.contentPadding,
    this.autovalidateMode,
    this.validator,
    this.onSubmitted,
    this.onChanged,
    this.icon,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _showPassword = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialValue != null && widget.initialValue!.isNotEmpty) {
      widget.controller?.text = widget.initialValue!;
    }
  }

  void _togglePasswordVisibility() {
    setState(() {
      _showPassword = !_showPassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius ?? 12.r;

    return Container(
      margin: widget.margin,
      decoration: BoxDecoration(
        color:
            widget.backgroundColor ?? context.appColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: widget.borderColor ?? context.appColors.outlineVariant,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: widget.controller,
              focusNode: widget.focusNode,
              keyboardType: widget.keyboardType,
              readOnly: widget.readOnly ?? false,
              autofocus: widget.autoFocus ?? false,
              autocorrect: widget.autoCorrect ?? false,
              enableSuggestions: widget.enableSuggestions ?? false,
              obscureText: (widget.isPassword ?? false)
                  ? !_showPassword
                  : (widget.isObscure ?? false),
              maxLines: widget.maxLines ?? 1,
              autovalidateMode: widget.autovalidateMode,
              validator: widget.validator,
              onFieldSubmitted: widget.onSubmitted,
              onChanged: widget.onChanged,
              obscuringCharacter: '•',
              decoration: InputDecoration(
                isDense: true,
                hintText: widget.hintText,
                hintStyle: (context.appTexts.bodyMedium ?? const TextStyle())
                    .copyWith(color: context.appColors.outline),
                contentPadding:
                    widget.contentPadding ??
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12).r,
                prefixIcon:
                    (widget.icon != null || (widget.isPassword ?? false))
                    ? Icon(
                        (widget.isPassword ?? false)
                            ? Icons.lock_outline_rounded
                            : widget.icon,
                        size: 18.r,
                        color: context.appColors.outline,
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius),
                  borderSide: BorderSide.none,
                ),
              ),
              style: (context.appTexts.bodyMedium ?? const TextStyle())
                  .copyWith(color: context.appColors.onSurface),
            ),
          ),
          if (widget.isPassword ?? false)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _togglePasswordVisibility,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14).r,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  switchInCurve: Curves.easeInCubic,
                  switchOutCurve: Curves.easeOutCubic,
                  child: Icon(
                    _showPassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    key: ValueKey(_showPassword),
                    size: 18.r,
                    color: context.appColors.outline,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
