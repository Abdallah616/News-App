import 'package:flutter/material.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/modules/news/widgets/article_image.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleBottomSheet extends StatelessWidget {
  final ArticleModel article;

  const ArticleBottomSheet({super.key, required this.article});

  static Future<void> show(BuildContext context, ArticleModel article) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => ArticleBottomSheet(article: article),
    );
  }

  Future<void> _onViewFullArticle(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final rawUrl = article.url?.trim();
    Navigator.pop(context);

    final uri = rawUrl != null ? Uri.tryParse(rawUrl) : null;
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.noValidLink)),
      );
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        messenger.showSnackBar(
          const SnackBar(content: Text(AppStrings.couldNotOpenLink)),
        );
      }
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.couldNotOpenLink)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sheetBg =
        theme.bottomSheetTheme.backgroundColor ?? theme.colorScheme.primary;
    final sheetFg = theme.colorScheme.onPrimary;

    final previewText = [article.content, article.description, article.title]
        .firstWhere(
          (text) => text != null && text.trim().isNotEmpty,
          orElse: () => '',
        )!
        .replaceAll('\r\n', '\n');

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: sheetBg,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ArticleImage(
                imageUrl: article.urlToImage,
                placeholderBg: sheetFg.withValues(alpha: 0.12),
                placeholderIconColor: sheetFg.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 8),
              Text(
                previewText,
                maxLines: 6,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: sheetFg,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _onViewFullArticle(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: sheetFg,
                  foregroundColor: sheetBg,
                ),
                child: const Text(AppStrings.viewFullArticle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
