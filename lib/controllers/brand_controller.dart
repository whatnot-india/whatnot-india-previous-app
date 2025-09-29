import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/brand_model.dart';
import '../utils/constants.dart';

class BrandController {
  static const String endpoint = '/brands';

  Future<List<BrandModel>> fetchBrands() async {
    final response = await http.get(Uri.parse('$baseApiUrl$endpoint'));
    if (response.statusCode == 200) {
      List jsonList = json.decode(response.body);
      return jsonList.map((json) => BrandModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load brands');
    }
  }
}
