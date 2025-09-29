import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

import 'package:path/path.dart';
import 'package:http_parser/http_parser.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mime/mime.dart'; 


import '../models/user_model.dart';
import '../utils/constants.dart';

class UserController {
  static const String baseUrl = backendBaseUrl; // ✅ Use your constant

  // 🔹 Sign Up
  static Future<UserModel?> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String type,
    required String accountNumber,
    required String ifscCode,
    Map<String, File>? documents,
  }) async {
    final uri = Uri.parse('$baseUrl/api/users/signup');
    var request = http.MultipartRequest('POST', uri);

    request.fields['name'] = name;
    request.fields['email'] = email;
    request.fields['phone'] = phone;
    request.fields['password'] = password;
    request.fields['type'] = type;
    request.fields['accountNumber'] = accountNumber;
    request.fields['ifscCode'] = ifscCode;

    
if (documents != null) {
  for (var entry in documents.entries) {
    final field = entry.key;
    final file = entry.value;

    final mimeType = lookupMimeType(file.path);
    if (mimeType == null) {
      throw Exception('Unsupported file type for $field');
    }

    final parts = mimeType.split('/'); // e.g. ["image", "jpeg"]

    final multipartFile = await http.MultipartFile.fromPath(
      field,
      file.path,
      contentType: MediaType(parts[0], parts[1]),
    );

    request.files.add(multipartFile);
  }
}

    final response = await request.send();
    final respStr = await response.stream.bytesToString();

    print('🔍 Status Code: ${response.statusCode}');
    print('🔍 Response Body: $respStr');

   if (response.statusCode == 201) {
  final data = json.decode(respStr);
  final user = UserModel.fromJson(data['user']);

  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLoggedIn', true);
  await prefs.setString('userId', user.id ?? '');

  return user;
}
else {
      throw Exception(json.decode(respStr)['error'] ?? 'Signup failed');
    }
  }

  // 🔐 Sign In
  // UserController.dart - after successful sign in
static Future<UserModel?> signin(String email, String password) async {
  final uri = Uri.parse('$baseUrl/api/users/signin');
  final response = await http.post(
    uri,
    headers: {'Content-Type': 'application/json'},
    body: json.encode({'email': email, 'password': password}),
  );

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    final user = UserModel.fromJson(data['user']);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('userId', user.id ?? '');

    return user;
  } else {
    throw Exception(json.decode(response.body)['error'] ?? 'Signin failed');
  }
}


  // 🔓 Logout (Dummy)
  static Future<void> logout() async {
  final uri = Uri.parse('$baseUrl/logout');
  await http.post(uri); // optional server call

  final prefs = await SharedPreferences.getInstance();
  await prefs.clear(); // clears isLoggedIn, userId, etc.
}

// 📤 Send OTP
static Future<void> sendOtp(String email) async {
  final uri = Uri.parse('$baseUrl/api/users/forgot-password');
  final response = await http.post(
    uri,
    headers: {'Content-Type': 'application/json'},
    body: json.encode({'email': email}),
  );

  if (response.statusCode != 200) {
    throw Exception(json.decode(response.body)['error'] ?? 'Failed to send OTP');
  }
}

// ✅ Verify OTP
static Future<void> verifyOtp(String email, String otp) async {
  final uri = Uri.parse('$baseUrl/api/users/verify-otp');
  final response = await http.post(
    uri,
    headers: {'Content-Type': 'application/json'},
    body: json.encode({'email': email, 'otp': otp}),
  );

  if (response.statusCode != 200) {
    throw Exception(json.decode(response.body)['error'] ?? 'OTP verification failed');
  }
}

// 🔐 Reset Password
static Future<void> resetPassword(String email, String otp, String newPassword) async {
  final uri = Uri.parse('$baseUrl/api/users/reset-password');
  final response = await http.post(
    uri,
    headers: {'Content-Type': 'application/json'},
    body: json.encode({'email': email, 'otp': otp, 'newPassword': newPassword}),
  );

  if (response.statusCode != 200) {
    throw Exception(json.decode(response.body)['error'] ?? 'Reset password failed');
  }
}


}
