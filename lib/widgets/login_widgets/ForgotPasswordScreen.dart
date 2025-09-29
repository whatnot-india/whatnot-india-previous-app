import 'package:flutter/material.dart';
import '../../services/user_service.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _userService = UserService();

  bool _loading = false;
  String? _message;

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
      _message = null;
    });

    final result =
        await _userService.forgotPassword(_emailController.text.trim());

    setState(() {
      _loading = false;
      _message = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // same black background
      body: SafeArea(
        child: Stack(
          children: [
            // White container like Login Screen
            Positioned.fill(
              top: 120,
              child: Container(
                padding: const EdgeInsets.all(30),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(70),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_message != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Text(
                              _message!,
                              style: TextStyle(
                                color: _message!.toLowerCase().contains("error") ||
                                        _message!.toLowerCase().contains("fail")
                                    ? Colors.red
                                    : Colors.green,
                              ),
                            ),
                          ),

                        const SizedBox(height: 20),

                        const Text(
                          "Forgot Password",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Email field
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: "Enter your email",
                            border: UnderlineInputBorder(),
                          ),
                          validator: (v) => v == null || !v.contains("@")
                              ? "Enter a valid email"
                              : null,
                        ),

                        const SizedBox(height: 20),

                        // Reset Button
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
                                  onPressed: _submit,
                                  child: const Text(
                                    "Reset Password",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.white),
                                  ),
                                ),
                              ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Logo on top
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
