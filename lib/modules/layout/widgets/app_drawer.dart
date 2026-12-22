import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/extensions/padding_ext.dart';
import 'package:news_app/core/providers/settings_provider.dart';
import 'package:news_app/core/services/shared_preferences_service.dart';
import 'package:news_app/modules/layout/widgets/app_drawer_dropdown.dart';
import 'package:news_app/modules/layout/widgets/app_drawer_item.dart';
import 'package:provider/provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = context.watch<SettingsProvider>();
    return Column(
      spacing: 16,
      children: [
        Container(
          color: AppColors.white,
          width: .infinity,
          height: 200,
          child: Center(
            child: Text(
              'News App',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: .w700,
                color: AppColors.black,
              ),
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .stretch,
              spacing: 20,
              children: [
                AppDrawerItem(icon: AppAssets.homeIcon, title: 'Go To Home'),
                Divider(),
                AppDrawerItem(icon: AppAssets.themeIcon, title: 'Theme'),
                AppDrawerDropdown<ThemeMode>(
                  value: settingsProvider.currentTheme,
                  onChanged: settingsProvider.setCurrentTheme,
                  items: const {
                    ThemeMode.dark: 'Dark',
                    ThemeMode.light: 'Light',
                  },
                ),
                Divider(),
                AppDrawerItem(icon: AppAssets.languageIcon, title: 'Language'),
                AppDrawerDropdown<String>(
                  value: settingsProvider.currentLanguage,
                  onChanged: settingsProvider.setCurrentLanguage,
                  items: const {'en': 'English', 'ar': 'العربية'},
                ),
              ],
            ).setHorizontalPadding(16),
          ),
        ),
      ],
    );
  }
}
