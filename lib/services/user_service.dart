// services/user_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class UserService {
  final String baseUrl = "http://192.168.29.117:5047/api/users"; // Change if needed

  // Signup
  Future<Map<String, dynamic>?> signup(UserModel user, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/signup'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({...user.toJson(), "password": password}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201) {
        return {
          "message": "User registered successfully",
          "user": UserModel.fromJson(data['user']),
          "kycStatus": data['kycStatus']
        };
      } else {
        return {"error": data['error'] ?? "Failed to register"};
      }
    } catch (e) {
      return {"error": e.toString()};
    }
  }


  // Signin
  Future<Map<String, dynamic>?> signin(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/signin'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {
          "token": data['token'],
          "user": UserModel.fromJson(data['user']),
          "kycStatus": data['kycStatus']
        };
      } else {
        return {"error": data['message'] ?? "Invalid credentials"};
      }
    } catch (e) {
      return {"error": e.toString()};
    }
  }

  // Forgot Password
  Future<String?> forgotPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/forgot-password'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email}),
      );

      if (response.statusCode == 200) {
        return "Temporary password sent to your email";
      } else {
        final data = jsonDecode(response.body);
        return data['message'] ?? "Error sending temporary password";
      }
    } catch (e) {
      return e.toString();
    }
  }


  // Get All Users (Admin only)
  Future<List<UserModel>> getAllUsers(String token) async {
    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load users");
    }
  }

  // Get Single User
  Future<UserModel?> getUserById(String id, String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/$id'),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  // Update User
  Future<UserModel?> updateUser(
      String id, UserModel updatedUser, String token) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json"
      },
      body: jsonEncode(updatedUser.toJson()),
    );

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  // Delete User
  Future<bool> deleteUser(String id, String token) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/$id'),
      headers: {"Authorization": "Bearer $token"},
    );

    return response.statusCode == 200;
  }
}
