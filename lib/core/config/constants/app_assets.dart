abstract class AppAssets {
  static const String _images = 'assets/images';
  static const String _icons = 'assets/icons';
  static String _themedImage(String fileName, bool isDark) =>
      '$_images/${isDark ? 'dark' : 'light'}/$fileName';

  static const String homeIcon = '$_icons/home_icon.svg';

  static String logo(bool isDark) => _themedImage('news_logo.png', isDark);
  static String business(bool isDark) => _themedImage('business.png', isDark);
  static String entertainment(bool isDark) =>
      _themedImage('entertainment.png', isDark);
}
