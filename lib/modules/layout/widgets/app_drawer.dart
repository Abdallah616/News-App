import 'package:flutter/material.dart';
import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/extensions/padding_ext.dart';
import 'package:news_app/core/providers/settings_provider.dart';
import 'package:news_app/modules/layout/widgets/app_drawer_dropdown.dart';
import 'package:news_app/modules/layout/widgets/app_drawer_item.dart';
import 'package:provider/provider.dart';

class AppDrawer extends StatelessWidget {
  final VoidCallback? onHomeTap;
  const AppDrawer({super.key, this.onHomeTap});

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
              AppStrings.appTitle,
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
                AppDrawerItem(
                  icon: AppAssets.homeIcon,
                  title: AppStrings.goToHome,
                  onTap: onHomeTap,
                ),
                Divider(),
                AppDrawerItem(
                  icon: AppAssets.themeIcon,
                  title: AppStrings.theme,
                ),
                AppDrawerDropdown<ThemeMode>(
                  value: settingsProvider.currentTheme,
                  onChanged: settingsProvider.setCurrentTheme,
                  items: const {
                    ThemeMode.dark: AppStrings.themeDark,
                    ThemeMode.light: AppStrings.themeLight,
                  },
                ),
                Divider(),
                AppDrawerItem(
                  icon: AppAssets.languageIcon,
                  title: AppStrings.language,
                ),
                AppDrawerDropdown<String>(
                  value: settingsProvider.currentLanguage,
                  onChanged: settingsProvider.setCurrentLanguage,
                  items: const {
                    'en': AppStrings.languageEnglish,
                    'ar': AppStrings.languageArabic,
                  },
                ),
              ],
            ).setHorizontalPadding(16),
          ),
        ),
      ],
    );
  }
}
