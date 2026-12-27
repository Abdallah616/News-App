import 'package:flutter/material.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/config/theme/app_colors.dart';

class StatusMessage extends StatelessWidget {
  final IconData icon;
  final String message;
  final VoidCallback? onRetry;
  final Color? textColor;

  const StatusMessage({
    super.key,
    required this.icon,
    required this.message,
    this.onRetry,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(icon, size: 48, color: AppColors.mutedGrey),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(color: textColor),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 4),
              SizedBox(
                width: 140,
                child: ElevatedButton(
                  onPressed: onRetry,
                  child: const Text(AppStrings.retry),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
