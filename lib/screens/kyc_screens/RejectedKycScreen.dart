import 'package:flutter/material.dart';
import '../kyc_screens/KycScreen.dart';

class RejectedKycScreen extends StatelessWidget {
  final String? reason; // optional reason from backend

  const RejectedKycScreen({super.key, this.reason});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("KYC Rejected")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 80),
              const SizedBox(height: 16),
              const Text(
                "Your KYC has been rejected.",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (reason != null)
                Text(
                  "Reason: $reason",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.black54),
                ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const KycScreen()),
                  );
                },
                child: const Text("Re-upload Documents"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
