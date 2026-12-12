import 'package:elbono_news/core/healpers/app_assets.dart';

/// Represents a news category and maps category names to theme-aware image assets.
class CategoryModel {
  final String name;
  final String lightImage;
  final String darkImage;

  const CategoryModel({
    required this.name,
    required this.lightImage,
    required this.darkImage,
  });

  static const List<CategoryModel> allCategories = [
    CategoryModel(
      name: 'General',
      lightImage: AppAssets.genralLight,
      darkImage: AppAssets.generalDark,
    ),
    CategoryModel(
      name: 'Business',
      lightImage: AppAssets.businessLight,
      darkImage: AppAssets.businessDark,
    ),
    CategoryModel(
      name: 'Sports',
      lightImage: AppAssets.sportLight,
      darkImage: AppAssets.sportDark,
    ),
    CategoryModel(
      name: 'Technology',
      lightImage: AppAssets.technologyLight,
      darkImage: AppAssets.technologyDark,
    ),
    CategoryModel(
      name: 'Entertainment',
      lightImage: AppAssets.entertainmentLight,
      darkImage: AppAssets.entertainmentDark,
    ),
    CategoryModel(
      name: 'Health',
      lightImage: AppAssets.healthLight,
      darkImage: AppAssets.healthDark,
    ),
    CategoryModel(
      name: 'Science',
      lightImage: AppAssets.scienceLight,
      darkImage: AppAssets.scienceDark,
    ),
  ];

  /// Returns the asset path matching [categoryName] and the active theme brightness.
  static String imageForCategory(String categoryName, {required bool isDark}) {
    final normalized = categoryName.trim().toLowerCase();
    for (final category in allCategories) {
      if (category.name.toLowerCase() == normalized) {
        return isDark ? category.lightImage : category.darkImage;
      }
    }
    return isDark ? AppAssets.genralLight : AppAssets.generalDark;
  }
}
