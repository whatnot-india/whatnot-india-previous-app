class BankDetails {
  final String? id;
  final String bankName;
  final String accountHolderName;
  final String ifscCode;
  final String accountNumber;
  final String? branch;
  final String? userId;

  BankDetails({
    this.id,
    required this.bankName,
    required this.accountHolderName,
    required this.ifscCode,
    required this.accountNumber,
    this.branch,
    this.userId,
  });

  factory BankDetails.fromJson(Map<String, dynamic> json) {
    return BankDetails(
      id: json['_id'],
      bankName: json['bankName'],
      accountHolderName: json['accountHolderName'],
      ifscCode: json['ifscCode'],
      accountNumber: json['accountNumber'],
      branch: json['branch'],
      userId: json['user'] is Map ? json['user']['_id'] : json['user'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "bankName": bankName,
      "accountHolderName": accountHolderName,
      "ifscCode": ifscCode,
      "accountNumber": accountNumber,
      "branch": branch,
    };
  }
}
