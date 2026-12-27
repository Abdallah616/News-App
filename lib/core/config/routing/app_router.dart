import 'package:flutter/material.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/config/routing/app_routing_name.dart';
import 'package:news_app/modules/layout/pages/layout_view.dart';
import 'package:news_app/modules/news/pages/search_view.dart';
import 'package:news_app/modules/splash/splash_view.dart';

abstract class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutingNames.initial:
        return MaterialPageRoute<void>(
          builder: (_) => const SplashView(),
          settings: settings,
        );
      case AppRoutingNames.layout:
        return MaterialPageRoute<void>(
          builder: (_) => const LayoutView(),
          settings: settings,
        );
      case AppRoutingNames.search:
        return MaterialPageRoute<void>(
          builder: (_) => const SearchView(),
          settings: settings,
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) => Scaffold(
            body: Center(child: Text(AppStrings.noRouteDefined(settings.name))),
          ),
          settings: settings,
        );
    }
  }
}
