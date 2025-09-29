// lib/controllers/banner_controller.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/banner_model.dart';
import '../utils/constants.dart';

class BannerController {
  static Future<List<BannerModel>> fetchBanners() async {
    final response = await http.get(Uri.parse('$baseApiUrl/banners'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => BannerModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load banners');
    }
  }
}
