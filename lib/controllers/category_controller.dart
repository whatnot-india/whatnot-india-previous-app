// lib/services/category_controller.dart
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category_model.dart';
import '../utils/constants.dart';

class CategoryService {
  static const String endpoint = '/categories';

  static Future<List<CategoryModel>> fetchCategories() async {
    final response = await http.get(Uri.parse('$baseApiUrl$endpoint'));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => CategoryModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  static Future<List<CategoryModel>> fetchCategoriesByBrand(
    String brandId,
  ) async {
    final response = await http.get(Uri.parse('$baseApiUrl$endpoint/$brandId'));



    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => CategoryModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load categories for brand');
    }
  }
}
