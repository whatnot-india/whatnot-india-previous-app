import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order_model.dart';
import '../utils/constants.dart'; // define `baseUrl` here

class OrderController {
  static Future<List<OrderModel>> fetchAllOrders() async {
    final url = Uri.parse('$baseHostUrl/api/orders');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => OrderModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load orders');
    }
  }
}
