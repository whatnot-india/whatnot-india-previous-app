// models/address_model.dart

class AddressModel {
  final String? id;
  final String user;
  final String name;
  final String addressLine;
  final String city;
  final String state;
  final String postalCode;
  final String mobile;

  AddressModel({
    this.id,
    required this.user,
    required this.name,
    required this.addressLine,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.mobile,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['_id'],
      user: json['user'],
      name: json['name'],
      addressLine: json['addressLine'],
      city: json['city'],
      state: json['state'],
      postalCode: json['postalCode'],
      mobile: json['mobile'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user,
      'name': name,
      'addressLine': addressLine,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'mobile': mobile,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AddressModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
