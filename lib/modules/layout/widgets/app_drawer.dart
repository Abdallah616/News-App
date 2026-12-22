import 'package:flutter/material.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/extensions/padding_ext.dart';
import 'package:news_app/modules/layout/widgets/app_drawer_item.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      spacing: 16,
      children: [
        Container(
          color: AppColors.white,
          width: .infinity,
          height: 250,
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
        Column(
          spacing: 20,
          children: [AppDrawerItem(), Divider()],
        ).setHorizontalPadding(16),
      ],
    );
  }
}
