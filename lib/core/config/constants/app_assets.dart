abstract class AppAssets {
  static const String _images = 'assets/images';
  static const String _icons = 'assets/icons';
  static String _themedImage(String fileName, bool isDark) =>
      '$_images/${isDark ? 'dark' : 'light'}/$fileName';
  static String _themedIcon(String fileName, bool isDark) =>
      '$_icons/${isDark ? 'dark' : 'light'}/$fileName';

  static const String homeIcon = '$_icons/home_icon.svg';
  static const String dropDownIcon = '$_icons/drop_down_icon.svg';
  static const String themeIcon = '$_icons/theme_icon.svg';
  static const String languageIcon = '$_icons/language_icon.svg';
  static const String searchIcon = '$_icons/Search_icon.svg';

  static String logo(bool isDark) => _themedImage('news_logo.png', isDark);
  static String business(bool isDark) => _themedImage('business.png', isDark);
  static String entertainment(bool isDark) =>
      _themedImage('entertainment.png', isDark);
}
