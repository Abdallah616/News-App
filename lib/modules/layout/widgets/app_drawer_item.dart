import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/extensions/padding_ext.dart';

class AppDrawerItem extends StatelessWidget {
  const AppDrawerItem({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text('data', style: theme.textTheme.titleLarge);
  }
}
