import 'package:flutter/material.dart';
import 'package:news_app/core/config/theme/app_colors.dart';

class ArticleImage extends StatelessWidget {
  final String? imageUrl;
  final Color? placeholderBg;
  final Color? placeholderIconColor;

  const ArticleImage({
    super.key,
    required this.imageUrl,
    this.placeholderBg,
    this.placeholderIconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor =
        placeholderBg ?? theme.colorScheme.onSurface.withValues(alpha: 0.08);
    final iconColor = placeholderIconColor ?? AppColors.mutedGrey;

    Widget buildPlaceholder() {
      return ColoredBox(
        color: bgColor,
        child: Center(
          child: Icon(Icons.newspaper_rounded, size: 40, color: iconColor),
        ),
      );
    }

    final url = imageUrl?.trim();
    return AspectRatio(
      aspectRatio: 16 / 10,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: url != null && url.isNotEmpty
            ? Image.network(
                url,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return ColoredBox(
                    color: bgColor,
                    child: const Center(
                      child: CircularProgressIndicator.adaptive(),
                    ),
                  );
                },
                errorBuilder: (_, _, _) => buildPlaceholder(),
              )
            : buildPlaceholder(),
      ),
    );
  }
}
