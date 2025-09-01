import 'package:news_app/app_assets.dart';

class CategoryModel {
  String id;
  String name;
  String image;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
  });

  static List<CategoryModel> categories = [
    CategoryModel(id: '', name: 'General', image: AppAssets.generalBackground),
    CategoryModel(id: '', name: 'Sport', image: AppAssets.sportBackground),
    CategoryModel(id: '', name: 'Busniess', image: AppAssets.businessBackground),
    CategoryModel(id: '', name: 'Technology', image: AppAssets.techBackground),
    CategoryModel(id: '', name: 'Helth', image: AppAssets.healthBackground),
    CategoryModel(id: '', name: 'Science', image: AppAssets.scienceBackground),
    CategoryModel(id: '', name: 'Entertainment', image: AppAssets.entertainmentBackground),
  ];
}
