import 'package:flutter/material.dart';
import 'package:news_app/core/config/routing/app_router.dart';
import 'package:news_app/core/config/routing/app_routing_name.dart';
import 'package:news_app/core/config/theme/app_theme_manager.dart';
import 'package:news_app/core/services/app_services.dart';
import 'package:news_app/core/services/shared_preferences_service.dart';
import 'package:provider/provider.dart';

import 'core/providers/settings_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppServices.init();
  runApp(
    ChangeNotifierProvider(
      create: (_) => SettingsProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final settingsProvider = context.watch<SettingsProvider>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemeManager.lightTheme,
      darkTheme: AppThemeManager.darkTheme,
      themeMode: settingsProvider.currentTheme,
      initialRoute: AppRoutingNames.initial,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
