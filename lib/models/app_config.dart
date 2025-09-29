class Maintenance {
  final bool isUnderMaintenance;
  final String message;
  final DateTime? startTime;
  final DateTime? endTime;

  Maintenance({
    required this.isUnderMaintenance,
    required this.message,
    this.startTime,
    this.endTime,
  });

  factory Maintenance.fromJson(Map<String, dynamic> json) {
    return Maintenance(
      isUnderMaintenance: json['isUnderMaintenance'] ?? false,
      message: json['message'] ?? '',
      startTime: json['startTime'] != null ? DateTime.parse(json['startTime']) : null,
      endTime: json['endTime'] != null ? DateTime.parse(json['endTime']) : null,
    );
  }
}

class AppConfig {
  final bool showSplash;
  final String splashImageUrl;
  final Maintenance maintenance;

  AppConfig({
    required this.showSplash,
    required this.splashImageUrl,
    required this.maintenance,
  });

  factory AppConfig.fromJson(Map<String, dynamic> json) {
    return AppConfig(
      showSplash: json['showSplash'] ?? false,
      splashImageUrl: json['splashImageUrl'] ?? '',
      maintenance: Maintenance.fromJson(json['maintenance'] ?? {}),
    );
  }
}