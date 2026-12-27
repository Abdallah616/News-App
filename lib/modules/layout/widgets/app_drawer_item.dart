import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/extensions/padding_ext.dart';

class AppDrawerItem extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback? onTap;
  const AppDrawerItem({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Bounceable(
      onTap: onTap,
      hitTestBehavior: .opaque,
      child: Row(
        spacing: 8,
        children: [
          SvgPicture.asset(icon, width: 24, height: 24),
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(color: AppColors.white),
          ),
        ],
      ).setHorizontalPadding(16),
    );
  }
}
