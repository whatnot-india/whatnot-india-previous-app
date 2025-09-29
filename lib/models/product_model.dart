// lib/models/product_model.dart

class Brand {
  final String id;
  final String name;
  final String image;

  Brand({required this.id, required this.name, required this.image});

  factory Brand.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return Brand(id: '', name: 'Unknown', image: '');
    }
    return Brand(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class Category {
  final String id;
  final String name;
  final String image;

  Category({required this.id, required this.name, required this.image});

  factory Category.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return Category(id: '', name: 'Unknown', image: '');
    }
    return Category(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class Product {
  final String id;
  final String name;
  final String skuid;
  final String eanCode;
  final String serialNumber;
  final String? description;
  final double originalPrice;
  final double? offerPrice;
  final int quantity;
  final String? productTitle;
  final String? productContent;
  final String? productDetails;
  final List<String> images;
  final Brand? brand;
  final Category? category;

  Product({
    required this.id,
    required this.name,
    required this.skuid,
    required this.eanCode,
    required this.serialNumber,
    this.description,
    required this.originalPrice,
    this.offerPrice,
    required this.quantity,
    this.productTitle,
    this.productContent,
    this.productDetails,
    required this.images,
    this.brand,
    this.category,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'],
      name: json['name'] ?? '',
      skuid: json['skuid'] ?? '',
      eanCode: json['eanCode'] ?? '',
      serialNumber: json['serialNumber'] ?? '',
      description: json['description'],
      originalPrice: (json['originalPrice'] ?? 0).toDouble(),
      offerPrice: json['offerPrice'] != null
          ? (json['offerPrice']).toDouble()
          : null,
      quantity: json['quantity'] ?? 0,
      productTitle: json['productTitle'],
      productContent: json['productContent'],
      productDetails: json['productDetails'],
      images: List<String>.from(json['images'] ?? []),
      brand: json['brand'] != null ? Brand.fromJson(json['brand']) : null,
      category: json['category'] != null
          ? Category.fromJson(json['category'])
          : null,
    );
  }
}
