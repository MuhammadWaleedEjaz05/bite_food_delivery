import 'package:bite_food_delivery/app/theme/app_text_styles.dart';
import 'package:bite_food_delivery/core/extensions/theme_extensions.dart';
import 'package:bite_food_delivery/features/authentication/bloc/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/home/widgets/home_motion.dart';
import 'package:bite_food_delivery/l10n/app_localizations.dart';
import 'package:bite_food_delivery/widgets/app_primary_button.dart';
import 'package:bite_food_delivery/widgets/app_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfileEditDialog extends StatefulWidget {
  final String title;
  final String initialValue;
  final String fieldKey;
  final IconData? icon;
  final Color? accentColor;

  const ProfileEditDialog({
    super.key,
    required this.title,
    required this.initialValue,
    required this.fieldKey,
    this.icon,
    this.accentColor,
  });

  @override
  State<ProfileEditDialog> createState() => _ProfileEditDialogState();
}

class _ProfileEditDialogState extends State<ProfileEditDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
    _controller.addListener(_onChanged);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    super.dispose();
  }

  TextInputType get _keyboardType => switch (widget.fieldKey) {
    'email' => TextInputType.emailAddress,
    'phoneNumber' => TextInputType.phone,
    'bio' => TextInputType.multiline,
    _ => TextInputType.name,
  };

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;
    final accent = widget.accentColor ?? colors.primary;
    final isMultiline = widget.fieldKey == 'bio';

    return Dialog(
      backgroundColor: colors.surfaceContainerLow,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h).r,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28).r,
        side: BorderSide(
          color: dark
              ? Colors.white.withValues(alpha: 0.10)
              : colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22).r,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[
                  Container(
                    width: 42.r,
                    height: 42.r,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: dark ? 0.22 : 0.12),
                      borderRadius: BorderRadius.circular(14).r,
                    ),
                    child: Icon(widget.icon, size: 20.r, color: accent),
                  ),
                  12.horizontalSpace,
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        'UPDATE FIELD',
                        style: AppTextStyles.labelSmall(context).copyWith(
                          color: accent,
                          fontSize: 9.5.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                      AppText(
                        t.editTitle(widget.title),
                        style: AppTextStyles.titleLarge(
                          context,
                        ).copyWith(fontWeight: FontWeight.w900),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                  style: IconButton.styleFrom(
                    backgroundColor: colors.surfaceContainerHighest.withValues(
                      alpha: dark ? 0.5 : 0.7,
                    ),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            18.verticalSpace,
            TextFormField(
              controller: _controller,
              autofocus: true,
              keyboardType: _keyboardType,
              maxLines: isMultiline ? 3 : 1,
              style: AppTextStyles.bodyLarge(context),
              decoration: InputDecoration(
                filled: true,
                fillColor: colors.surfaceContainerHighest.withValues(
                  alpha: dark ? 0.35 : 0.45,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ).r,
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        onPressed: _controller.clear,
                        icon: Icon(
                          Icons.cancel_rounded,
                          size: 18.r,
                          color: colors.onSurfaceVariant,
                        ),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18).r,
                  borderSide: BorderSide(
                    color: colors.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18).r,
                  borderSide: BorderSide(
                    color: colors.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18).r,
                  borderSide: BorderSide(color: accent, width: 1.8),
                ),
              ),
            ),
            20.verticalSpace,
            HomeShimmerSweep(
              radius: 24,
              intensity: 0.30,
              child: AppPrimaryButton(
                label: t.save,
                borderRadius: 24,
                onTap: () {
                  final newValue = _controller.text.trim();
                  context.read<UserAuthCubit>().updateUserProfile({
                    widget.fieldKey: newValue,
                  });
                  Navigator.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
