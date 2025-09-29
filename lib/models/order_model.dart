

class Address {
  final String name;
  final String city;
  final String state;

  Address({required this.name, required this.city, required this.state});

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      name: json['name'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
    );
  }
}

class OrderModel {
  final String id;
  final UserModel user;
  final ProductModel product;
  final int quantity;
  final double amount;
  final String paymentId;
  final String razorpayOrderId;
  final String paymentStatus;
  final DateTime createdAt;
  final Address address;

  OrderModel({
    required this.id,
    required this.user,
    required this.product,
    required this.quantity,
    required this.amount,
    required this.paymentId,
    required this.razorpayOrderId,
    required this.paymentStatus,
    required this.createdAt,
    required this.address,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['_id'] ?? '',
      user: UserModel.fromJson(json['userId']),
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
      amount: (json['amount'] ?? 0).toDouble(),
      paymentId: json['paymentId'] ?? '',
      razorpayOrderId: json['razorpayOrderId'] ?? '',
      paymentStatus: json['paymentStatus'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
      address: Address.fromJson(json['address']),
    );
  }
}


class UserModel {
  final String id;
  final String name;
  final String email;

  UserModel({required this.id, required this.name, required this.email});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}


class ProductModel {
  final String id;
  final String name;

  ProductModel({required this.id, required this.name});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
    );
  }
}
