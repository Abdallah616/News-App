import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract class AppThemeManager {
  static const BorderRadius _radius16 = BorderRadius.all(Radius.circular(16));

  // ── Light Theme ──────────────────────────────────────────────────────────
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.white,
    colorScheme: const ColorScheme.light(
      primary: AppColors.black,
      onPrimary: AppColors.white,
      secondary: AppColors.grey,
      onSecondary: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.black,
      outline: AppColors.black,
      error: AppColors.error,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.transparent,
      foregroundColor: AppColors.black,
      iconTheme: IconThemeData(color: AppColors.black),
      titleTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
    ),
    iconTheme: const IconThemeData(color: AppColors.black),
    // Drawer body stays dark (#171717) with a white header in both modes
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.black,
      surfaceTintColor: AppColors.transparent,
    ),
    tabBarTheme: const TabBarThemeData(
      tabAlignment: TabAlignment.start,
      dividerColor: AppColors.transparent,
      indicatorColor: AppColors.black,
      labelColor: AppColors.black,
      unselectedLabelColor: AppColors.mutedGrey,
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      unselectedLabelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),
    cardTheme: const CardThemeData(
      color: AppColors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: _radius16,
        side: BorderSide(color: AppColors.black, width: 1),
      ),
    ),
    // Article preview sheet inverts to dark in light mode
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.black,
      surfaceTintColor: AppColors.transparent,
      shape: RoundedRectangleBorder(borderRadius: _radius16),
    ),
    dividerTheme: const DividerThemeData(color: AppColors.grey, thickness: 1),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.transparent,
      hintStyle: const TextStyle(color: AppColors.mutedGrey, fontSize: 16),
      prefixIconColor: AppColors.black,
      suffixIconColor: AppColors.black,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: _outlineBorder(AppColors.black),
      enabledBorder: _outlineBorder(AppColors.black),
      focusedBorder: _outlineBorder(AppColors.black, width: 1.5),
      errorBorder: _outlineBorder(AppColors.error),
      focusedErrorBorder: _outlineBorder(AppColors.error, width: 1.5),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.white,
        minimumSize: const Size(double.infinity, 52),
        shape: const RoundedRectangleBorder(borderRadius: _radius16),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        color: AppColors.black,
        fontSize: 24,
        fontWeight: FontWeight.w500,
      ),
      titleLarge: TextStyle(
        color: AppColors.black,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      titleMedium: TextStyle(
        color: AppColors.black,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: TextStyle(
        color: AppColors.black,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: TextStyle(
        color: AppColors.black,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      bodySmall: TextStyle(
        color: AppColors.mutedGrey,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
  );

  // ── Dark Theme ───────────────────────────────────────────────────────────
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.black,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.white,
      onPrimary: AppColors.black,
      secondary: AppColors.grey,
      onSecondary: AppColors.black,
      surface: AppColors.black,
      onSurface: AppColors.white,
      outline: AppColors.white,
      error: AppColors.error,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.transparent,
      foregroundColor: AppColors.white,
      iconTheme: IconThemeData(color: AppColors.white),
      titleTextStyle: TextStyle(
        color: AppColors.white,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
    ),
    iconTheme: const IconThemeData(color: AppColors.white),
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.black,
      surfaceTintColor: AppColors.transparent,
    ),
    tabBarTheme: const TabBarThemeData(
      tabAlignment: TabAlignment.start,
      dividerColor: AppColors.transparent,
      indicatorColor: AppColors.white,
      labelColor: AppColors.white,
      unselectedLabelColor: AppColors.mutedGrey,
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      unselectedLabelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),
    cardTheme: const CardThemeData(
      color: AppColors.black,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: _radius16,
        side: BorderSide(color: AppColors.white, width: 1),
      ),
    ),
    // Article preview sheet inverts to white in dark mode
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.transparent,
      shape: RoundedRectangleBorder(borderRadius: _radius16),
    ),
    dividerTheme: const DividerThemeData(color: AppColors.white, thickness: 1),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.transparent,
      hintStyle: const TextStyle(color: AppColors.mutedGrey, fontSize: 16),
      prefixIconColor: AppColors.white,
      suffixIconColor: AppColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: _outlineBorder(AppColors.white),
      enabledBorder: _outlineBorder(AppColors.white),
      focusedBorder: _outlineBorder(AppColors.white, width: 1.5),
      errorBorder: _outlineBorder(AppColors.error),
      focusedErrorBorder: _outlineBorder(AppColors.error, width: 1.5),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.black,
        minimumSize: const Size(double.infinity, 52),
        shape: const RoundedRectangleBorder(borderRadius: _radius16),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        color: AppColors.white,
        fontSize: 24,
        fontWeight: FontWeight.w500,
      ),
      titleLarge: TextStyle(
        color: AppColors.white,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      titleMedium: TextStyle(
        color: AppColors.white,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: TextStyle(
        color: AppColors.white,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: TextStyle(
        color: AppColors.white,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      bodySmall: TextStyle(
        color: AppColors.mutedGrey,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
  );

  static OutlineInputBorder _outlineBorder(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: _radius16,
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
