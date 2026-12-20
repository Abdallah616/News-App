import 'package:flutter/material.dart';
import 'package:news_app/core/config/routing/app_router.dart';
import 'package:news_app/core/config/routing/app_routing_name.dart';
import 'package:news_app/core/config/theme/app_theme_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemeManager.lightTheme,
      darkTheme: AppThemeManager.darkTheme,
      themeMode: ThemeMode.light,
      initialRoute: AppRoutingNames.initial,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
