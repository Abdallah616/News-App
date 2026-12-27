import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/constants/app_strings.dart';

class CategoryModel {
  final String id;
  final String title;
  final String Function(bool isDark) image;

  const CategoryModel({
    required this.id,
    required this.title,
    required this.image,
  });

  static final List<CategoryModel> categories = [
    CategoryModel(
      id: 'general',
      title: AppStrings.categoryGeneral,
      image: AppAssets.general,
    ),
    CategoryModel(
      id: 'business',
      title: AppStrings.categoryBusiness,
      image: AppAssets.business,
    ),
    CategoryModel(
      id: 'sports',
      title: AppStrings.categorySports,
      image: AppAssets.sport,
    ),
    CategoryModel(
      id: 'technology',
      title: AppStrings.categoryTechnology,
      image: AppAssets.technology,
    ),
    CategoryModel(
      id: 'science',
      title: AppStrings.categoryScience,
      image: AppAssets.science,
    ),
    CategoryModel(
      id: 'health',
      title: AppStrings.categoryHealth,
      image: AppAssets.health,
    ),
    CategoryModel(
      id: 'entertainment',
      title: AppStrings.categoryEntertainment,
      image: AppAssets.entertainment,
    ),
  ];
}
