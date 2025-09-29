// lib/controllers/app_config_controller.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/app_config.dart';
import '../utils/constants.dart';

class AppConfigController with ChangeNotifier {
  AppConfig? _config;

  AppConfig? get config => _config;

  Future<void> fetchAppConfig() async {
    try {
      final response = await http.get(Uri.parse(appConfigUrl));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _config = AppConfig.fromJson(data);
        notifyListeners();
      } else {
        throw Exception('Failed to load config: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
