import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/order_model.dart';
import '../utils/constants.dart'; // contains baseApiUrl

class OrderService {
  static Future<List<OrderModel>> fetchOrders() async {
    final response = await http.get(Uri.parse('$baseApiUrl/orders'));

    if (response.statusCode == 200) {
      final List jsonData = json.decode(response.body);
      return jsonData.map((e) => OrderModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load orders");
    }
  }
  static Future<List<OrderModel>> fetchOrdersForUser(String userId) async {
  final response = await http.get(Uri.parse('$baseApiUrl/orders?userId=$userId'));

  if (response.statusCode == 200) {
    final List jsonData = json.decode(response.body);
    return jsonData.map((e) => OrderModel.fromJson(e)).toList();
  } else {
    throw Exception("Failed to load user orders");
  }
}

}
