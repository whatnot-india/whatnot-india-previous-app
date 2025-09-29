import 'package:flutter/material.dart';

class MaintenanceScreen extends StatelessWidget {
  final String message;
  final DateTime? startTime;
  final DateTime? endTime;

  const MaintenanceScreen({
    super.key,
    required this.message,
    this.startTime,
    this.endTime,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.build, size: 80, color: Colors.orange),
              const SizedBox(height: 20),
              const Text(
                'Maintenance Break',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Text(message, textAlign: TextAlign.center),
              if (startTime != null && endTime != null) ...[
                const SizedBox(height: 20),
                Text(
                  'From: ${startTime.toString()}',
                  textAlign: TextAlign.center,
                ),
                Text(
                  'To: ${endTime.toString()}',
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
  