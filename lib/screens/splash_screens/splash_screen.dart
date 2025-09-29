// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../home_screen/home_screen.dart';
// import '../loginscrens/login_screen.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   Future<void> _init() async {
//   final prefs = await SharedPreferences.getInstance();
//   final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
//   final kycStatus = prefs.getString('kycStatus');

//   await Future.delayed(const Duration(seconds: 2));

//   if (!mounted) return;

//   if (isLoggedIn) {
//     if (kycStatus == null) {
//       // Navigator.pushReplacement(
//       //   context,
//       //   MaterialPageRoute(builder: (_) => const KycGetReadyScreen()),
//       // );
//     } else if (kycStatus == "PENDING") {
//       // Navigator.push(
//       //   context,
//       //   MaterialPageRoute(builder: (_) => const KycPendingScreen()),
//       // );
//     } else if (kycStatus == "APPROVED") {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const HomeScreen()),
//       );
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const LoginScreen()),
//       );
//     }
//   } else {
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const LoginScreen()),
//     );
//   }
// }


//   @override
//   void initState() {
//     super.initState();
//     _init();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white, // set your brand color if needed
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // App logo
//             Image.asset(
//               'assets/images/logo.ico', // make sure to add your logo in assets folder
//               height: 100,
//             ),
//             const SizedBox(height: 20),

//             // App name or tagline
//             const Text(
//               "Welcome to What Not Buddy",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),

//             const SizedBox(height: 30),

//             // Loading indicator
//             const CircularProgressIndicator(),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../home_screen/home_screen.dart';
import '../kyc_screens/KycScreen.dart';
import '../kyc_screens/RejectedKycScreen.dart';
import '../kyc_screens/pending_kyc_screen.dart';
import '../../services/kyc_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final KycService _kycService = KycService();

  @override
  void initState() {
    super.initState();
    _checkLoginAndKyc();
  }

  Future<void> _checkLoginAndKyc() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final userId = prefs.getString('userId');

    if (!isLoggedIn || userId == null) {
      Navigator.pushReplacementNamed(context, "/login");
      return;
    }

    try {
      // ✅ Always get fresh KYC status from backend
      final kycStatus = await _kycService.getKycStatus(userId);

      if (kycStatus == null || kycStatus.isEmpty) {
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
      // fallback → ask user to login again
      prefs.clear();
      Navigator.pushReplacementNamed(context, "/login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
