import 'package:news_app/core/models/article_model.dart';

class ArticlesResponse {
  final String status;
  final int totalResults;
  final List<ArticleModel> articles;
  final String? code;
  final String? message;

  const ArticlesResponse({
    required this.status,
    required this.totalResults,
    required this.articles,
    this.code,
    this.message,
  });

  bool get isSuccess => status == 'ok';

  factory ArticlesResponse.fromJson(Map<String, dynamic> json) {
    final rawArticles = (json['articles'] as List<dynamic>?) ?? const [];
    final articles = rawArticles
        .whereType<Map<String, dynamic>>()
        .map(ArticleModel.fromJson)
        .where((article) => article.title != '[Removed]')
        .toList();

    return ArticlesResponse(
      status: (json['status'] as String?) ?? 'error',
      totalResults: (json['totalResults'] as int?) ?? 0,
      articles: articles,
      code: json['code'] as String?,
      message: json['message'] as String?,
    );
  }
}
