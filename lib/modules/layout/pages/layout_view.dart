import 'package:flutter/material.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/modules/layout/widgets/app_drawer.dart';

class LayoutView extends StatelessWidget {
  const LayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Home', style: theme.textTheme.titleLarge)),
      drawer: Drawer(backgroundColor: AppColors.black, child: AppDrawer()),
    );
  }
}
