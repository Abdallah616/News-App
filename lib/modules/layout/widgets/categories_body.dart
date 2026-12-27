import 'package:flutter/material.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/models/category_model.dart';
import 'package:news_app/modules/layout/widgets/category_card_item.dart';

class CategoriesBody extends StatelessWidget {
  final bool isDark;
  final ValueChanged<CategoryModel> onCategoryTap;

  const CategoriesBody({
    super.key,
    required this.isDark,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      key: const PageStorageKey('home_categories'),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Text(
            AppStrings.categoriesHeader,
            style: theme.textTheme.headlineSmall?.copyWith(height: 1.4),
          ),
          ...List.generate(CategoryModel.categories.length, (index) {
            final category = CategoryModel.categories[index];
            return CategoryCardItem(
              category: category,
              isDark: isDark,
              isImageLeft: index.isEven,
              onTap: () => onCategoryTap(category),
            );
          }),
        ],
      ),
    );
  }
}
