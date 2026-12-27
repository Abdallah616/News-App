import 'package:flutter/material.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/models/articles_response.dart';
import 'package:news_app/core/models/category_model.dart';
import 'package:news_app/core/models/sources_response.dart';
import 'package:news_app/core/network/api_exception.dart';
import 'package:news_app/core/network/news_api_service.dart';
import 'package:news_app/modules/news/widgets/article_bottom_sheet.dart';
import 'package:news_app/modules/news/widgets/article_card_item.dart';
import 'package:news_app/modules/news/widgets/status_message.dart';

class NewsView extends StatefulWidget {
  final CategoryModel category;

  const NewsView({super.key, required this.category});

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  Future<SourcesResponse>? _sourcesFuture;
  final Map<String, Future<ArticlesResponse>> _articlesFutures = {};
  int _selectedSourceIndex = 0;

  @override
  void initState() {
    super.initState();
    _sourcesFuture = _loadSources();
  }

  Future<SourcesResponse> _loadSources() {
    return NewsApiService.getSources(category: widget.category.id);
  }

  void _retrySources() {
    setState(() {
      _selectedSourceIndex = 0;
      _articlesFutures.clear();
      _sourcesFuture = _loadSources();
    });
  }

  Future<ArticlesResponse> _getArticlesFuture(String sourceId) {
    return _articlesFutures.putIfAbsent(
      sourceId,
      () => NewsApiService.getTopHeadlines(sources: [sourceId]),
    );
  }

  void _retryArticles(String sourceId) {
    setState(() {
      _articlesFutures[sourceId] = NewsApiService.getTopHeadlines(
        sources: [sourceId],
      );
    });
  }

  Future<void> _refreshArticles(String sourceId) async {
    final future = NewsApiService.getTopHeadlines(sources: [sourceId]);
    setState(() {
      _articlesFutures[sourceId] = future;
    });
    try {
      await future;
    } catch (_) {}
  }

  String _errorMessage(Object? error) {
    if (error is ApiException) return error.message;
    return AppStrings.defaultError;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourcesResponse>(
      future: _sourcesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }

        if (snapshot.hasError) {
          return StatusMessage(
            icon: Icons.wifi_off_rounded,
            message: _errorMessage(snapshot.error),
            onRetry: _retrySources,
          );
        }

        final sources = (snapshot.data?.sources ?? const [])
            .where((source) => source.id != null && source.id!.isNotEmpty)
            .toList();

        if (sources.isEmpty) {
          return StatusMessage(
            icon: Icons.source_outlined,
            message: AppStrings.noNewsSourcesForCategory(widget.category.title),
            onRetry: _retrySources,
          );
        }

        final safeIndex = _selectedSourceIndex.clamp(0, sources.length - 1);
        final selectedSourceId = sources[safeIndex].id!;

        return DefaultTabController(
          key: ValueKey('${widget.category.id}_${sources.length}'),
          length: sources.length,
          initialIndex: safeIndex,
          child: Column(
            children: [
              TabBar(
                isScrollable: true,
                indicatorSize: TabBarIndicatorSize.label,
                padding: const EdgeInsets.only(left: 16),
                labelPadding: const EdgeInsets.only(right: 16),
                onTap: (index) {
                  setState(() => _selectedSourceIndex = index);
                },
                tabs: sources.map((source) => Tab(text: source.name)).toList(),
              ),
              Expanded(
                child: FutureBuilder<ArticlesResponse>(
                  future: _getArticlesFuture(selectedSourceId),
                  builder: (context, articleSnapshot) {
                    if (articleSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator.adaptive(),
                      );
                    }

                    if (articleSnapshot.hasError) {
                      return StatusMessage(
                        icon: Icons.error_outline_rounded,
                        message: _errorMessage(articleSnapshot.error),
                        onRetry: () => _retryArticles(selectedSourceId),
                      );
                    }

                    final articles = articleSnapshot.data?.articles ?? const [];
                    if (articles.isEmpty) {
                      return StatusMessage(
                        icon: Icons.article_outlined,
                        message: AppStrings.noArticlesAvailable,
                        onRetry: () => _retryArticles(selectedSourceId),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: () => _refreshArticles(selectedSourceId),
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        itemCount: articles.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          final article = articles[index];
                          return ArticleCardItem(
                            article: article,
                            onTap: () =>
                                ArticleBottomSheet.show(context, article),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
