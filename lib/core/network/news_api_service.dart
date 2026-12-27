import 'package:dio/dio.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/models/articles_response.dart';
import 'package:news_app/core/models/sources_response.dart';
import 'package:news_app/core/network/api_constants.dart';
import 'package:news_app/core/network/api_exception.dart';

enum NewsSortBy { relevancy, popularity, publishedAt }

enum ArticleSearchField { title, description, content }

abstract class NewsApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: const {ApiConstants.apiKeyHeader: ApiConstants.apiKey},
    ),
  );

  /// GET /v2/top-headlines/sources
  static Future<SourcesResponse> getSources({
    String? category,
    String? country,
  }) async {
    final json = await _get(
      ApiConstants.sourcesEndpoint,
      queryParameters: {
        if (category != null && category.isNotEmpty) 'category': category,
        if (country != null && country.isNotEmpty) 'country': country,
      },
    );
    return SourcesResponse.fromJson(json);
  }

  /// GET /v2/top-headlines
  static Future<ArticlesResponse> getTopHeadlines({
    String? country,
    String? category,
    List<String>? sources,
    String? q,
    int? pageSize,
    int? page,
  }) async {
    final hasSources = sources != null && sources.isNotEmpty;
    assert(
      !hasSources || (country == null && category == null),
      'NewsAPI does not allow mixing "sources" with "country" or "category".',
    );
    assert(
      pageSize == null || (pageSize >= 1 && pageSize <= 100),
      'pageSize must be between 1 and 100.',
    );

    final json = await _get(
      ApiConstants.topHeadlinesEndpoint,
      queryParameters: {
        if (country != null && country.isNotEmpty) 'country': country,
        if (category != null && category.isNotEmpty) 'category': category,
        if (hasSources) 'sources': sources.join(','),
        if (q != null && q.isNotEmpty) 'q': q,
        if (pageSize != null) 'pageSize': pageSize,
        if (page != null) 'page': page,
      },
    );
    return ArticlesResponse.fromJson(json);
  }

  /// GET /v2/everything
  static Future<ArticlesResponse> getEverything({
    String? q,
    List<ArticleSearchField>? searchIn,
    List<String>? sources,
    List<String>? domains,
    List<String>? excludeDomains,
    DateTime? from,
    DateTime? to,
    NewsSortBy? sortBy,
    int? pageSize,
    int? page,
  }) async {
    assert(q == null || q.length <= 500, 'q must be 500 characters or fewer.');
    assert(
      sources == null || sources.length <= 20,
      'NewsAPI allows a maximum of 20 sources in /v2/everything.',
    );
    assert(
      pageSize == null || (pageSize >= 1 && pageSize <= 100),
      'pageSize must be between 1 and 100.',
    );

    final json = await _get(
      ApiConstants.everythingEndpoint,
      queryParameters: {
        if (q != null && q.isNotEmpty) 'q': q,
        if (searchIn != null && searchIn.isNotEmpty)
          'searchIn': searchIn.map((f) => f.name).join(','),
        if (sources != null && sources.isNotEmpty) 'sources': sources.join(','),
        if (domains != null && domains.isNotEmpty) 'domains': domains.join(','),
        if (excludeDomains != null && excludeDomains.isNotEmpty)
          'excludeDomains': excludeDomains.join(','),
        if (from != null) 'from': _formatIso(from),
        if (to != null) 'to': _formatIso(to),
        if (sortBy != null) 'sortBy': sortBy.name,
        if (pageSize != null) 'pageSize': pageSize,
        if (page != null) 'page': page,
      },
    );
    return ArticlesResponse.fromJson(json);
  }

  static Future<Map<String, dynamic>> _get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    if (ApiConstants.apiKey.isEmpty) {
      throw const ApiException(
        code: 'missingApiKey',
        message: AppStrings.missingApiKey,
      );
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: queryParameters,
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException(message: AppStrings.emptyResponse);
      }
      if (data['status'] != 'ok') {
        throw ApiException(
          code: data['code'] as String?,
          message: (data['message'] as String?) ?? AppStrings.requestFailed,
        );
      }
      return data;
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  static String _formatIso(DateTime dateTime) {
    return dateTime
        .toUtc()
        .toIso8601String()
        .split('.')
        .first
        .replaceAll('Z', '');
  }
}
