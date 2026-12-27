import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/modules/news/widgets/article_image.dart';

class ArticleCardItem extends StatelessWidget {
  final ArticleModel article;
  final VoidCallback onTap;

  const ArticleCardItem({
    super.key,
    required this.article,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rawAuthor = article.author?.trim();
    final authorText = (rawAuthor != null && rawAuthor.isNotEmpty)
        ? rawAuthor
        : (article.source.name.isNotEmpty
              ? article.source.name
              : AppStrings.unknown);

    return Bounceable(
      onTap: onTap,
      hitTestBehavior: .opaque,
      child: Card(
        child: Padding(
          padding: .all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ArticleImage(imageUrl: article.urlToImage),
              const SizedBox(height: 10),
              Text(
                article.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      AppStrings.authorBy(authorText),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  if (article.timeAgo.isNotEmpty) ...[
                    const SizedBox(width: 12),
                    Text(article.timeAgo, style: theme.textTheme.bodySmall),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
