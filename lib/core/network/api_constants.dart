abstract class ApiConstants {
  static const String baseUrl = 'https://newsapi.org/v2';

  static const String sourcesEndpoint = '/top-headlines/sources';
  static const String topHeadlinesEndpoint = '/top-headlines';
  static const String everythingEndpoint = '/everything';

  static const String apiKeyHeader = 'X-Api-Key';
  static const String apiKey = String.fromEnvironment('NEWS_API_KEY');
}
