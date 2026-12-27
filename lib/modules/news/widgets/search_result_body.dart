import 'package:flutter/material.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/modules/news/widgets/article_bottom_sheet.dart';
import 'package:news_app/modules/news/widgets/article_card_item.dart';
import 'package:news_app/modules/news/widgets/status_message.dart';

class SearchResultsBody extends StatelessWidget {
  final bool isLoading;
  final String? errorMessage;
  final String query;
  final List<ArticleModel> articles;
  final VoidCallback onRetry;

  const SearchResultsBody({
    super.key,
    required this.isLoading,
    required this.errorMessage,
    required this.query,
    required this.articles,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator.adaptive());
    }

    if (errorMessage != null) {
      return StatusMessage(
        icon: Icons.error_outline_rounded,
        message: errorMessage!,
        onRetry: onRetry,
      );
    }

    if (query.isEmpty) {
      return const StatusMessage(
        icon: Icons.search_rounded,
        message: AppStrings.searchPrompt,
        textColor: AppColors.mutedGrey,
      );
    }

    if (articles.isEmpty) {
      return StatusMessage(
        icon: Icons.search_off_rounded,
        message: AppStrings.noArticlesFoundForQuery(query),
      );
    }

    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomInset),
      itemCount: articles.length,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final article = articles[index];
        return ArticleCardItem(
          article: article,
          onTap: () => ArticleBottomSheet.show(context, article),
        );
      },
    );
  }
}
