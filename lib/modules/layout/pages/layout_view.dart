import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/config/routing/app_routing_name.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/models/category_model.dart';
import 'package:news_app/core/providers/settings_provider.dart';
import 'package:news_app/modules/layout/widgets/app_drawer.dart';
import 'package:news_app/modules/layout/widgets/categories_body.dart';
import 'package:news_app/modules/news/pages/news_view.dart';
import 'package:provider/provider.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  CategoryModel? _selectedCategory;

  void _goHome() {
    _scaffoldKey.currentState?.closeDrawer();
    if (_selectedCategory != null) {
      setState(() => _selectedCategory = null);
    }
  }

  void _selectCategory(CategoryModel category) {
    setState(() => _selectedCategory = category);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = context.watch<SettingsProvider>().isDark;

    return PopScope(
      canPop: _selectedCategory == null,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        // Close the drawer first if it's open while viewing a category.
        if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
          _scaffoldKey.currentState?.closeDrawer();
          return;
        }
        setState(() => _selectedCategory = null);
      },
      child: Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          title: Text(
            _selectedCategory?.title ?? AppStrings.home,
            style: theme.textTheme.titleLarge,
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutingNames.search);
              },
              icon: SvgPicture.asset(
                AppAssets.searchIcon(isDark),
                width: 24,
                height: 24,
              ),
            ),
          ],
        ),
        drawer: Drawer(
          backgroundColor: AppColors.black,
          child: AppDrawer(onHomeTap: _goHome),
        ),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: _selectedCategory != null
              ? NewsView(
                  key: ValueKey(_selectedCategory!.id),
                  category: _selectedCategory!,
                )
              : CategoriesBody(
                  key: const ValueKey('home_categories'),
                  isDark: isDark,
                  onCategoryTap: _selectCategory,
                ),
        ),
      ),
    );
  }
}
