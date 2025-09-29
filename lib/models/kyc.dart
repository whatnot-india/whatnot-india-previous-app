class KycModel {
  final String? id;
  final String? userId;
  final String? name;
  final String? businessType;
  final Map<String, String>? documents;
  final String status;
  final String? rejectionReason;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  KycModel({
    this.id,
    this.userId,
    this.name,
    this.businessType,
    this.documents,
    this.status = "PENDING",
    this.rejectionReason,
    this.createdAt,
    this.updatedAt,
  });

  factory KycModel.fromJson(Map<String, dynamic> json) {
    return KycModel(
      id: json['_id'],
      userId: json['user'],
      name: json['name'],
      businessType: json['businessType'],
      documents: json['documents'] != null
          ? Map<String, String>.from(json['documents'])
          : null,
      status: json['status'] ?? "PENDING",
      rejectionReason: json['rejectionReason'],
      createdAt:
          json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "user": userId,
      "name": name,
      "businessType": businessType,
      "documents": documents,
      "status": status,
      "rejectionReason": rejectionReason,
    };
  }
}
