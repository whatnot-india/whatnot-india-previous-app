class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String type;
  final Map<String, dynamic> documents;
  final Map<String, dynamic> bankDetails;
  final bool emailVerified;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.type,
    required this.documents,
    required this.bankDetails,
    required this.emailVerified,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      type: json['type'],
      documents: Map<String, dynamic>.from(json['documents'] ?? {}),
      bankDetails: Map<String, dynamic>.from(json['bankDetails'] ?? {}),
      emailVerified: json['emailVerified'] ?? false,
    );
  }
}
