// lib/models/cart_model.dart

import 'package:flutter/material.dart';

class CartItem {
  final String productId;
  final String name;
  final String image;
  final double originalPrice;
  final double offerPrice;
  final String brandName; // ✅ include brand
  int quantity;

  CartItem({
    required this.productId,
    required this.name,
    required this.image,
    required this.originalPrice,
    required this.offerPrice,
    required this.brandName,
    required this.quantity,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    final productData = json['productId'];

    String productId = '';
    String name = '';
    String image = '';
    double originalPrice = 0;
    double offerPrice = 0;
    String brandName = '';

    if (productData == null) {
      debugPrint('[CartItem] productData is null: $json');
      // fallback to empty string id
    } else if (productData is String) {
      productId = productData;
    } else if (productData is Map<String, dynamic>) {
      productId = productData['_id']?.toString() ?? '';
      name = productData['name']?.toString() ?? '';
      if (productData['images'] != null &&
          productData['images'] is List &&
          productData['images'].isNotEmpty) {
        image = productData['images'][0]?.toString() ?? '';
      }
      originalPrice = (productData['originalPrice'] ?? 0).toDouble();
      offerPrice = (productData['offerPrice'] ?? 0).toDouble();
      if (productData['brand'] is Map) {
        brandName = productData['brand']['name']?.toString() ?? '';
      }
    }

    return CartItem(
      productId: productId.isEmpty
          ? (json['productId']?.toString() ?? '')
          : productId,
      name: json['name']?.toString() ?? name,
      image: json['image']?.toString() ?? image,
      originalPrice: (json['originalPrice'] ?? originalPrice).toDouble(),
      offerPrice: (json['offerPrice'] ?? offerPrice).toDouble(),
      brandName: brandName,
      quantity: (json['quantity'] ?? 1),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'image': image,
      'originalPrice': originalPrice,
      'offerPrice': offerPrice,
      'brandName': brandName,
      'quantity': quantity,
    };
  }
}

class Cart {
  final String userId;
  final List<CartItem> items;

  Cart({required this.userId, required this.items});

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      userId: json['userId'],
      items: (json['items'] as List<dynamic>)
          .map((item) => CartItem.fromJson(item))
          .toList(),
    );
  }
}
