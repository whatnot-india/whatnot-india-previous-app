// lib/controllers/cart_controller.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/cart_model.dart';
import '../utils/constants.dart';

class CartController with ChangeNotifier {
  Cart? cart;

  bool isLoading = false;

  Future<void> fetchCart(String userId) async {
    isLoading = true;
    notifyListeners();

    final response = await http.get(Uri.parse('$cartApiUrl/$userId'));
    if (response.statusCode == 200) {
      cart = Cart.fromJson(jsonDecode(response.body));
    } else {
      cart = null;
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> addToCart({
    required String userId,
    required String productId,
    required int quantity,
  }) async {
    final response = await http.post(
      Uri.parse('$cartApiUrl/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'userId': userId,
        'productId': productId,
        'quantity': quantity,
      }),
    );

    if (response.statusCode == 200) {
      await fetchCart(userId);
    }
  }

  Future<void> removeFromCart(String userId, String productId) async {
    final response = await http.delete(
      Uri.parse('$cartApiUrl/remove'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'userId': userId, 'productId': productId}),
    );

    if (response.statusCode == 200) {
      await fetchCart(userId);
    }
  }

  Future<void> updateQuantity(
    String userId,
    String productId,
    int quantity,
  ) async {
    final response = await http.put(
      Uri.parse('$cartApiUrl/update'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'userId': userId,
        'productId': productId,
        'quantity': quantity,
      }),
    );

    if (response.statusCode == 200) {
      await fetchCart(userId);
    }
  }

  double getTotal() {
    if (cart == null) return 0;
    return cart!.items.fold(
      0,
      (sum, item) => sum + item.quantity * item.offerPrice,
    );
  }

  double getTotalSavings() {
    if (cart == null) return 0;
    return cart!.items.fold(
      0,
      (sum, item) =>
          sum + ((item.originalPrice - item.offerPrice) * item.quantity),
    );
  }
}
