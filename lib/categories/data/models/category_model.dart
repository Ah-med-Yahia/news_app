import 'package:news_app/core/app_assets.dart';

class CategoryModel {
  String id;
  String name;
  String image;

  CategoryModel({required this.id, required this.name, required this.image});

  static List<CategoryModel> categories = [
    CategoryModel(
      id: 'general',
      name: 'General',
      image: AppAssets.generalBackground,
    ),
    CategoryModel(
      id: 'sports',
      name: 'Sport',
      image: AppAssets.sportBackground,
    ),
    CategoryModel(
      id: 'business',
      name: 'Busniess',
      image: AppAssets.businessBackground,
    ),
    CategoryModel(
      id: 'technology',
      name: 'Technology',
      image: AppAssets.techBackground,
    ),
    CategoryModel(
      id: 'health',
      name: 'Helth',
      image: AppAssets.healthBackground,
    ),
    CategoryModel(
      id: 'science',
      name: 'Science',
      image: AppAssets.scienceBackground,
    ),
    CategoryModel(
      id: 'entertainment',
      name: 'Entertainment',
      image: AppAssets.entertainmentBackground,
    ),
  ];
}
