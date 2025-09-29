// lib/services/auth_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user.dart';
import 'constants.dart';

class AuthService {
  static const _storage = FlutterSecureStorage();
  final String baseUrl = "$baseApiUrl/users"; // adjust if needed

  // Save token locally
  static Future<void> saveToken(String token) async {
    await _storage.write(key: 'authToken', value: token);
  }

  // Get token
  static Future<String?> getToken() async {
    return await _storage.read(key: 'authToken');
  }

  // Clear token (logout)
  static Future<void> clearToken() async {
    await _storage.delete(key: 'authToken');
  }

  // 🔑 Sign in
  Future<UserModel> signIn(String email, String password) async {
    final res = await http.post(
      Uri.parse("$baseUrl/signin"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      await saveToken(data['token']);
      return UserModel.fromJson(data['user']);
    } else {
      throw Exception(jsonDecode(res.body)['message'] ?? "Login failed");
    }
  }

  // 🔑 Sign up
  Future<UserModel> signUp(Map<String, dynamic> userData) async {
    final res = await http.post(
      Uri.parse("$baseUrl/signup"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(userData),
    );

    if (res.statusCode == 201) {
      final data = jsonDecode(res.body);

      // Save token after signup (if backend sends it)
      if (data['token'] != null) {
        await saveToken(data['token']);
      }

      return UserModel.fromJson(data['user']);
    } else {
      throw Exception(jsonDecode(res.body)['message'] ?? "Signup failed");
    }
  }

  // ✅ Fetch KYC Status
  // ✅ Get current user's KYC status
Future<String?> getKycStatus(String s) async {
  final token = await AuthService.getToken();

  final response = await http.get(
    Uri.parse("http://192.168.29.117:5047/api/kyc/my-kyc"), // ✅ Added /api
    headers: {"Authorization": "Bearer $token"},
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);

    // Debug log
    print("KYC API Response: $data");

    return data['status']; // works, because your API has "status" at root
  } else if (response.statusCode == 404) {
    return null; // No KYC found
  } else {
    throw Exception("Failed to fetch KYC status: ${response.statusCode}");
  }
}



}
