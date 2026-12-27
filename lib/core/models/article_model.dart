import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/models/source_model.dart';

class ArticleModel {
  final SourceModel source;
  final String? author;
  final String title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final DateTime? publishedAt;
  final String? content;

  const ArticleModel({
    required this.source,
    this.author,
    required this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      source: SourceModel.fromJson(
        (json['source'] as Map<String, dynamic>?) ?? const {},
      ),
      author: json['author'] as String?,
      title: (json['title'] as String?) ?? '',
      description: json['description'] as String?,
      url: json['url'] as String?,
      urlToImage: json['urlToImage'] as String?,
      publishedAt: json['publishedAt'] != null
          ? DateTime.tryParse(json['publishedAt'] as String)
          : null,
      content: json['content'] as String?,
    );
  }

  String get timeAgo {
    if (publishedAt == null) return '';
    final diff = DateTime.now().difference(publishedAt!);
    if (diff.isNegative || diff.inSeconds < 60) return AppStrings.justNow;
    if (diff.inMinutes < 60) {
      return AppStrings.minutesAgo(diff.inMinutes);
    }
    if (diff.inHours < 24) {
      return AppStrings.hoursAgo(diff.inHours);
    }
    return AppStrings.daysAgo(diff.inDays);
  }
}
