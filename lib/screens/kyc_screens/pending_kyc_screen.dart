import 'package:flutter/material.dart';
import '../loginscrens/login_screen.dart'; // ✅ import your LoginScreen

class PendingKycScreen extends StatelessWidget {
  const PendingKycScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("KYC Pending")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Your KYC is under review.\n\nPlease wait until it is approved.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  // ✅ Clear navigation stack and go back to Login
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                },
                child: const Text("Go back to Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
