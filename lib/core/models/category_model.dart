import 'package:news_app/core/config/constants/app_assets.dart';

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
    CategoryModel(id: 'general', title: 'General', image: AppAssets.general),
    CategoryModel(id: 'business', title: 'Business', image: AppAssets.business),
    CategoryModel(id: 'sports', title: 'Sports', image: AppAssets.sport),
    CategoryModel(
      id: 'technology',
      title: 'Technology',
      image: AppAssets.technology,
    ),
    CategoryModel(id: 'science', title: 'Science', image: AppAssets.science),
    CategoryModel(id: 'health', title: 'Health', image: AppAssets.health),
    CategoryModel(
      id: 'entertainment',
      title: 'Entertainment',
      image: AppAssets.entertainment,
    ),
  ];
}
