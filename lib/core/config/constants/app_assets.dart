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
  static String searchIcon(bool isDark) =>
      _themedIcon('search_icon.svg', isDark);
  static String arrowLeftIcon(bool isDark) =>
      _themedIcon('arrow_left_icon.svg', isDark);
  static String arrowRightIcon(bool isDark) =>
      _themedIcon('arrow_right_icon.svg', isDark);

  static String logo(bool isDark) => _themedImage('news_logo.png', isDark);
  static String general(bool isDark) => _themedImage('general.png', isDark);
  static String business(bool isDark) => _themedImage('business.png', isDark);
  static String sport(bool isDark) => _themedImage('sport.png', isDark);
  static String technology(bool isDark) =>
      _themedImage('technology.png', isDark);
  static String science(bool isDark) => _themedImage('science.png', isDark);
  static String health(bool isDark) => _themedImage('health.png', isDark);
  static String entertainment(bool isDark) =>
      _themedImage('entertainment.png', isDark);
}
