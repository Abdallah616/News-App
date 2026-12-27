abstract class AppStrings {
  // ── General / Common ───────────────────────────────────────────────────────
  static const String retry = 'Retry';
  static const String unknown = 'Unknown';

  // ── Layout & Drawer ────────────────────────────────────────────────────────
  static const String home = 'Home';
  static const String appTitle = 'News App';
  static const String goToHome = 'Go To Home';
  static const String theme = 'Theme';
  static const String themeDark = 'Dark';
  static const String themeLight = 'Light';
  static const String language = 'Language';
  static const String languageEnglish = 'English';
  static const String languageArabic = 'العربية';

  // ── Categories ─────────────────────────────────────────────────────────────
  static const String categoriesHeader =
      'Good Morning\nHere is Some News For You';
  static const String viewAll = 'View All';
  static const String categoryGeneral = 'General';
  static const String categoryBusiness = 'Business';
  static const String categorySports = 'Sports';
  static const String categoryTechnology = 'Technology';
  static const String categoryScience = 'Science';
  static const String categoryHealth = 'Health';
  static const String categoryEntertainment = 'Entertainment';

  // ── News & Article ─────────────────────────────────────────────────────────
  static String authorBy(String author) => 'By : $author';
  static const String viewFullArticle = 'View Full Article';
  static const String noValidLink = 'No valid link available for this article.';
  static const String couldNotOpenLink = 'Could not open the article link.';
  static String noNewsSourcesForCategory(String category) =>
      'No news sources found for $category.';
  static const String noArticlesAvailable =
      'No articles available for this source.';

  // ── Search ─────────────────────────────────────────────────────────────────
  static const String searchHint = 'Search';
  static const String searchPrompt = 'Search for news articles';
  static String noArticlesFoundForQuery(String query) =>
      'No articles found for "$query".';

  // ── Errors & Exceptions ────────────────────────────────────────────────────
  static const String connectionTimeout =
      'Connection timed out. Please try again.';
  static const String noInternetConnection = 'No internet connection.';
  static const String requestCancelled = 'Request was cancelled.';
  static const String defaultError = 'Something went wrong. Please try again.';
  static const String missingApiKey =
      'Pass your key with --dart-define=NEWS_API_KEY=your_key.';
  static const String emptyResponse = 'Empty response from server.';
  static const String requestFailed = 'Request failed.';

  // ── Time ───────────────────────────────────────────────────────────────────
  static const String justNow = 'Just now';
  static String minutesAgo(int minutes) =>
      '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
  static String hoursAgo(int hours) =>
      '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
  static String daysAgo(int days) => '$days ${days == 1 ? 'day' : 'days'} ago';

  // ── Routing ────────────────────────────────────────────────────────────────
  static String noRouteDefined(String? name) => 'No route defined for $name';
}
