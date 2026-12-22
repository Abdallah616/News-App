import 'package:flutter/material.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/extensions/padding_ext.dart';
import 'package:news_app/core/models/category_model.dart';
import 'package:news_app/core/providers/settings_provider.dart';
import 'package:news_app/modules/layout/widgets/app_drawer.dart';
import 'package:news_app/modules/layout/widgets/category_card_item.dart';
import 'package:provider/provider.dart';

class LayoutView extends StatelessWidget {
  const LayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = context.watch<SettingsProvider>().isDark;
    return Scaffold(
      appBar: AppBar(title: Text('Home', style: theme.textTheme.titleLarge)),
      drawer: Drawer(backgroundColor: AppColors.black, child: AppDrawer()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Text(
              'Good Morning\nHere is Some News For You',
              style: theme.textTheme.headlineSmall?.copyWith(height: 1.4),
            ),
            ...List.generate(CategoryModel.categories.length, (index) {
              final category = CategoryModel.categories[index];
              return CategoryCardItem(
                category: category,
                isDark: isDark,
                isImageLeft: index.isEven,
              );
            }),
          ],
        ),
      ),
    );
  }
}
