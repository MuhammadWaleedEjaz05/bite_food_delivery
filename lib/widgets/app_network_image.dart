import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bite_food_delivery/core/extensions/theme_extension.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.radius = 20,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  final String url;
  final double? height;
  final double? width;
  final double radius;
  final BoxFit fit;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final trimmedUrl = url.trim();
    final uri = Uri.tryParse(trimmedUrl);
    final valid =
        uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty;
    final placeholder = fallback ?? const _ImagePlaceholder();
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius).r,
      child: SizedBox(
        width: width,
        height: height,
        child: valid
            ? CachedNetworkImage(
                imageUrl: trimmedUrl,
                width: width,
                height: height,
                fit: fit,
                fadeInDuration: const Duration(milliseconds: 280),
                fadeOutDuration: const Duration(milliseconds: 180),
                placeholder: (_, _) => placeholder,
                errorWidget: (_, _, _) => placeholder,
              )
            : placeholder,
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: dark
              ? [const Color(0xFF1A1A23), const Color(0xFF281F22)]
              : [const Color(0xFFEEECE9), const Color(0xFFE4DDD8)],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.restaurant_rounded,
          size: 28.r,
          color: context.appColors.onSurfaceVariant.withValues(alpha: 0.45),
        ),
      ),
    );
  }
}
