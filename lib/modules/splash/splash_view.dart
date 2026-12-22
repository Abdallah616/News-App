import 'dart:async';

import 'package:flutter/material.dart';
import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/routing/app_routing_name.dart';
import 'package:news_app/core/providers/settings_provider.dart';
import 'package:provider/provider.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutingNames.layout);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<SettingsProvider>().isDark;
    return Scaffold(body: Center(child: Image.asset(AppAssets.logo(isDark))));
  }
}
