import 'package:flutter/material.dart';

import '../../models/user.dart';
import '../../services/user_service.dart';


class UserScreen extends StatefulWidget {
  final String token;
  final Map<String, dynamic> user;

  const UserScreen({super.key, required this.token, required this.user});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final _userService = UserService();
  late UserModel _userModel;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchUserDetails();
  }

  void _fetchUserDetails() async {
    final user = UserModel.fromJson(widget.user);
    setState(() {
      _userModel = user;
      _loading = false;
    });
  }

  void _logout() {
    Navigator.pushReplacementNamed(context, "/login");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Details"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text("Name: ${_userModel.name}",
                        style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Text("Email: ${_userModel.email}",
                        style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Text("Mobile: ${_userModel.mobile}",
                        style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Text("Role: ${_userModel.role}",
                        style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Text("Address: ${_userModel.address ?? '-'}",
                        style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Text("City: ${_userModel.city ?? '-'}",
                        style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Text("State: ${_userModel.state ?? '-'}",
                        style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Text("Pincode: ${_userModel.pincode ?? '-'}",
                        style: const TextStyle(fontSize: 18)),
                  ],
                ),
              ),
            ),
    );
  }
}
