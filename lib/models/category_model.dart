import '../utils/constants.dart';

class CategoryModel {
  final String id;
  final String name;
  final String image;
  final String brandId;
  final String brandName;
  final String brandImage;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.brandId,
    required this.brandName,
    required this.brandImage,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    // ✅ Resolve brand image to full URL
    String rawBrandImage = json['brand']['image'] ?? '';
    String resolvedBrandImage;
    if (rawBrandImage.startsWith('http')) {
      resolvedBrandImage = rawBrandImage;
    } else if (rawBrandImage.startsWith('/')) {
      resolvedBrandImage = '$backendBaseUrl$rawBrandImage';
    } else {
      resolvedBrandImage = '$backendBaseUrl/$rawBrandImage';
    }

    // ✅ Resolve category image to full URL
    String rawCategoryImage = json['image'] ?? '';
    String resolvedCategoryImage;
    if (rawCategoryImage.startsWith('http')) {
      resolvedCategoryImage = rawCategoryImage;
    } else if (rawCategoryImage.startsWith('/')) {
      resolvedCategoryImage = '$backendBaseUrl$rawCategoryImage';
    } else {
      resolvedCategoryImage = '$backendBaseUrl/$rawCategoryImage';
    }

    return CategoryModel(
      id: json['_id'],
      name: json['name'],
      image: resolvedCategoryImage,
      brandId: json['brand']['_id'],
      brandName: json['brand']['name'],
      brandImage: resolvedBrandImage,
    );
  }
}
