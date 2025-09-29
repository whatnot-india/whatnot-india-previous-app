import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/kyc.dart';
import '../utils/auth_service.dart';
import '../utils/constants.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class KycService {
  final String baseUrl = "$baseApiUrl/kyc";

  // ✅ Submit / Update KYC documents
  Future<KycModel?> submitKyc({
    required String businessType,
    required Map<String, File> documents,
  }) async {
    final token = await AuthService.getToken();
    final uri = Uri.parse("$baseUrl/documents");

    var request = http.MultipartRequest("POST", uri);
    request.headers["Authorization"] = "Bearer $token";
    request.fields["businessType"] = businessType;

    documents.forEach((field, file) {
      request.files.add(http.MultipartFile.fromBytes(
        field,
        file.readAsBytesSync(),
        filename: file.path.split("/").last,
      ));
    });

    final response = await request.send();
    if (response.statusCode == 200) {
      final body = await response.stream.bytesToString();
      return KycModel.fromJson(jsonDecode(body));
    } else {
      throw Exception("Failed to submit KYC: ${response.statusCode}");
    }
  }

  // ✅ Fetch business types + required docs
Future<Map<String, List<String>>> getBusinessTypes() async {
  final response = await http.get(
    Uri.parse("$baseUrl/business-types"),
  );

  if (response.statusCode == 200) {
    final Map<String, dynamic> data = jsonDecode(response.body);
    return data.map((key, value) =>
        MapEntry(key, List<String>.from(value as List)));
  } else {
    throw Exception("Failed to fetch business types");
  }
}

// ✅ Get current user's KYC status
Future<String?> getKycStatus(String userId) async {
  final token = await AuthService.getToken();

  final response = await http.get(
    Uri.parse("$baseUrl/my-kyc"),
    headers: {"Authorization": "Bearer $token"},
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return data['status']; // "PENDING", "APPROVED", "REJECTED"
  } else if (response.statusCode == 404) {
    return null; // No KYC found
  } else {
    throw Exception("Failed to fetch KYC status: ${response.statusCode}");
  }
}


  // ✅ View own KYC
  Future<KycModel?> getMyKyc() async {
    final token = await AuthService.getToken();
    final response = await http.get(
      Uri.parse("$baseUrl/my-kyc"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      return KycModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 404) {
      return null; // no KYC yet
    } else {
      throw Exception("Failed to fetch KYC: ${response.statusCode}");
    }
  }

  // ✅ Re-upload if rejected
  Future<KycModel?> reuploadKyc(String kycId, Map<String, File> documents) async {
    final token = await AuthService.getToken();
    final uri = Uri.parse("$baseUrl/reupload/$kycId");

    var request = http.MultipartRequest("POST", uri);
    request.headers["Authorization"] = "Bearer $token";

    documents.forEach((field, file) {
      request.files.add(http.MultipartFile.fromBytes(
        field,
        file.readAsBytesSync(),
        filename: file.path.split("/").last,
      ));
    });

    final response = await request.send();
    if (response.statusCode == 200) {
      final body = await response.stream.bytesToString();
      return KycModel.fromJson(jsonDecode(body));
    } else {
      throw Exception("Failed to re-upload KYC: ${response.statusCode}");
    }
  }

  // ✅ Admin - Get all KYC
  Future<List<KycModel>> getAllKycs() async {
    final token = await AuthService.getToken();
    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => KycModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch KYCs");
    }
  }

  // ✅ Admin - Get pending KYC
  Future<List<KycModel>> getPendingKycs() async {
    final token = await AuthService.getToken();
    final response = await http.get(
      Uri.parse("$baseUrl/pending"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => KycModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch pending KYCs");
    }
  }

  // ✅ Admin - Approve KYC
  Future<KycModel?> approveKyc(String kycId) async {
    final token = await AuthService.getToken();
    final response = await http.put(
      Uri.parse("$baseUrl/approve/$kycId"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      return KycModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to approve KYC");
    }
  }

  // ✅ Admin - Reject KYC
  Future<KycModel?> rejectKyc(String kycId, String reason) async {
    final token = await AuthService.getToken();
    final response = await http.put(
      Uri.parse("$baseUrl/reject/$kycId"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"reason": reason}),
    );

    if (response.statusCode == 200) {
      return KycModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to reject KYC");
    }
  }
}
