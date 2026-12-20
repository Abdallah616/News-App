abstract class AppAssets {
  static const String _images = 'assets/images';
  static const String _iconsPath = 'assets/icons';
  static String _themedImage(String fileName, bool isDark) =>
      '$_images/${isDark ? 'dark' : 'light'}/$fileName';

  static String logo(bool isDark) => _themedImage('news_logo.png', isDark);
  static String business(bool isDark) => _themedImage('business.png', isDark);
  static String entertainment(bool isDark) =>
      _themedImage('entertainment.png', isDark);
}
