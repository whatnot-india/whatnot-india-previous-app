// lib/controllers/product_service.dart

import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';
import '../utils/constants.dart';

class ProductService {
  final String endpoint = '/products';

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseApiUrl$endpoint'));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => Product.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }

  Future<List<Product>> fetchProductsByBrand(String brandId) async {
    try {
      final url = '$baseApiUrl$endpoint/brand/$brandId';
      final response = await http.get(Uri.parse(url));

      print('➡️ Requesting: $url');
      print('⬅️ Status: ${response.statusCode}');
      print('⬅️ Body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => Product.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load products by brand');
      }
    } catch (e) {
      print('🔥 Exception: $e');
      throw Exception('Error fetching brand products: $e');
    }
  }

  Future<List<Product>> fetchProductsByCategory(String categoryId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseApiUrl$endpoint/category/$categoryId'),
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => Product.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load products by category');
      }
    } catch (e) {
      throw Exception('Error fetching category products: $e');
    }
  }
}
