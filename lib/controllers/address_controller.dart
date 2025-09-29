// controllers/address_controller.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/address_model.dart';
import '../utils/constants.dart';

class AddressController with ChangeNotifier {
  List<AddressModel> _addresses = [];
  final String baseUrl = '$baseApiUrl/address';

  List<AddressModel> get addresses => _addresses;

  Future<void> fetchAddresses(String userId) async {
    final url = Uri.parse('$baseUrl/$userId');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      _addresses = data.map((json) => AddressModel.fromJson(json)).toList();
      notifyListeners();
    } else {
      throw Exception('Failed to load addresses');
    }
  }

  Future<void> addAddress(AddressModel address) async {
    final url = Uri.parse('$baseUrl/add');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(address.toJson()),
    );

    if (response.statusCode == 201) {
      final newAddress = AddressModel.fromJson(json.decode(response.body));
      _addresses.add(newAddress);
      notifyListeners();
    } else {
      print('Status: ${response.statusCode}');
      print('Body: ${response.body}');
      throw Exception('Failed to add address: ${response.body}');
    }
  }

  Future<void> updateAddress(AddressModel address) async {
    if (address.id == null) return;

    final url = Uri.parse('$baseUrl/${address.id}');
    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(address.toJson()),
    );

    if (response.statusCode == 200) {
      final index = _addresses.indexWhere((a) => a.id == address.id);
      if (index != -1) {
        _addresses[index] = address;
        notifyListeners();
      }
    } else {
      throw Exception('Failed to update address');
    }
  }

  Future<void> deleteAddress(String id) async {
    final url = Uri.parse('$baseUrl/$id');
    final response = await http.delete(url);

    if (response.statusCode == 200) {
      _addresses.removeWhere((a) => a.id == id);
      notifyListeners();
    } else {
      throw Exception('Failed to delete address');
    }
  }
}
