class UserModel {
  final String? id;
  final String name;
  final String mobile;
  final String email;
  final String? address;
  final String? state;
  final String? city;
  final String? pincode;
  final String role;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // ✅ New fields
  final String? kycStatus;
  final String? kycId;

  UserModel({
    this.id,
    required this.name,
    required this.mobile,
    required this.email,
    this.address,
    this.state,
    this.city,
    this.pincode,
    this.role = "user",
    this.createdAt,
    this.updatedAt,
    this.kycStatus,
    this.kycId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'],
      name: json['name'],
      mobile: json['mobile'],
      email: json['email'],
      address: json['address'],
      state: json['state'],
      city: json['city'],
      pincode: json['pincode'],
      role: json['role'] ?? "user",
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      kycStatus: json['kycStatus'],
      kycId: json['kycId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "mobile": mobile,
      "email": email,
      "address": address,
      "state": state,
      "city": city,
      "pincode": pincode,
      "role": role,
      // No kycStatus in POST body — it's set by server
    };
  }
}
