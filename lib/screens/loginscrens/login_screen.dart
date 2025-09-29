import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/auth_service.dart';
import '../../widgets/login_widgets/ForgotPasswordScreen.dart';
import '../home_screen/home_screen.dart';
import '../kyc_screens/KycScreen.dart';
import '../kyc_screens/RejectedKycScreen.dart';
import '../kyc_screens/pending_kyc_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthService();

  bool _obscurePassword = true;
  bool _loading = false;
  String? _error;

  void _login() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final user = await _authService.signIn(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userId', user.id ?? "");

      final kycStatus = await _authService.getKycStatus(user.id!);

      if (kycStatus != null) {
        await prefs.setString('kycStatus', kycStatus);
      } else {
        await prefs.remove('kycStatus');
      }

      if (kycStatus == null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const KycScreen()),
        );
      } else if (kycStatus == "PENDING") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const PendingKycScreen()),
        );
      } else if (kycStatus == "APPROVED") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      } else if (kycStatus == "REJECTED") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const RejectedKycScreen()),
        );
      }
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // black background
      body: SafeArea(
        child: Stack(
          children: [
            // 🔥 White container filling bottom
            Positioned.fill(
              top: 120, // move upwards (overlapping behind logo)
              child: Container(
                padding: const EdgeInsets.all(30),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(70),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_error != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            _error!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),

                      const SizedBox(height: 20),

                      // 🔥 Welcome Back text
                      const Text(
                        "Welcome Back",
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w900,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Username field
                      TextField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: "Username",
                          border: UnderlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Password field
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: "Password",
                          border: const UnderlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Forgot password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      const ForgotPasswordScreen()),
                            );
                          },
                          child: const Text(
                            "Forgot Password?",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Login button
                      _loading
                          ? const CircularProgressIndicator()
                          : SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: Colors.black,
                                ),
                                onPressed: _login,
                                child: const Text(
                                  "Sign In",
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.white),
                                ),
                              ),
                            ),

                      const SizedBox(height: 10),

                      // Signup link
                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const SignupScreen()),
                            );
                          },
                          child: const Text(
                            "Create an account",
                            style: TextStyle(color: Colors.black87),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 🔥 Logo on top
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 0),
                child: Image.asset(
                  "assets/logos/logo.png",
                  height: 90,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
