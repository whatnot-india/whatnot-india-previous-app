import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/bank_details_model.dart';

class BankService {
  static const String baseUrl = "http://192.168.29.117:5047/api/bank"; // 👈 change

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  /// Add or Update Bank Details
  Future<BankDetails> saveBankDetails(BankDetails details) async {
    final token = await _getToken();
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(details.toJson()),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return BankDetails.fromJson(data['bank']);
    } else {
      throw Exception(jsonDecode(response.body)['error'] ?? "Failed to save bank details");
    }
  }

  /// Fetch Logged-in User's Bank Details
  Future<BankDetails?> getMyBankDetails() async {
    final token = await _getToken();
    final response = await http.get(
      Uri.parse("$baseUrl/my-bank"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return BankDetails.fromJson(data);
    } else if (response.statusCode == 404) {
      return null; // no bank details yet
    } else {
      throw Exception(jsonDecode(response.body)['error'] ?? "Failed to fetch bank details");
    }
  }

  /// Admin: Get All Bank Details
  Future<List<BankDetails>> getAllBankDetails() async {
    final token = await _getToken();
    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((json) => BankDetails.fromJson(json)).toList();
    } else {
      throw Exception(jsonDecode(response.body)['error'] ?? "Failed to fetch all bank details");
    }
  }
}
