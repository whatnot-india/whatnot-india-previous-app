// import 'dart:io';
// import 'package:flutter/material.dart';

// import '../../controllers/user_controller.dart';
// import '../../widgets/login_widgets/document_upload_field.dart';

// class SignUpScreen extends StatefulWidget {
//   const SignUpScreen({super.key});

//   @override
//   State<SignUpScreen> createState() => _SignUpScreenState();
// }

// class _SignUpScreenState extends State<SignUpScreen> {
//   final _formKey = GlobalKey<FormState>();

//   final nameCtrl = TextEditingController();
//   final emailCtrl = TextEditingController();
//   final phoneCtrl = TextEditingController();
//   final passwordCtrl = TextEditingController();
//   final accountCtrl = TextEditingController();
//   final ifscCtrl = TextEditingController();
//   String userType = 'owner';

//   // Document files
//   File? panCardFile;
//   File? aadhaarCardFile;
//   File? gstCertFile;
//   File? companyIncorpFile;
//   File? cancelledChequeFile;
//   File? addressProofFile;
//   File? trademarkCertFile;

//   bool loading = false;

//   void signupUser() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => loading = true);

//     try {
//       final user = await UserController.signup(
//         name: nameCtrl.text,
//         email: emailCtrl.text,
//         phone: phoneCtrl.text,
//         password: passwordCtrl.text,
//         type: userType,
//         accountNumber: accountCtrl.text,
//         ifscCode: ifscCtrl.text,
//         documents: {
//           if (panCardFile != null) 'panCard': panCardFile!,
//           if (aadhaarCardFile != null) 'aadhaarCard': aadhaarCardFile!,
//           if (gstCertFile != null) 'gstCertificate': gstCertFile!,
//           if (companyIncorpFile != null)
//             'companyIncorporation': companyIncorpFile!,
//           if (cancelledChequeFile != null)
//             'cancelledCheque': cancelledChequeFile!,
//           if (addressProofFile != null) 'addressProof': addressProofFile!,
//           if (trademarkCertFile != null) 'trademarkCert': trademarkCertFile!,
//         },
//       );

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Signup successful: ${user?.name}')),
//       );
//       Navigator.pop(context);
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Signup failed: $e')));
//     } finally {
//       setState(() => loading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Sign Up')),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//               padding: const EdgeInsets.all(16),
//               child: Form(
//                 key: _formKey,
//                 child: ListView(
//                   children: [
//                     TextFormField(
//                       controller: nameCtrl,
//                       decoration: const InputDecoration(labelText: 'Name'),
//                       validator: (val) => val!.isEmpty ? 'Required' : null,
//                     ),
//                     TextFormField(
//                       controller: emailCtrl,
//                       decoration: const InputDecoration(labelText: 'Email'),
//                       validator: (val) =>
//                           val!.contains('@') ? null : 'Invalid Email',
//                     ),
//                     TextFormField(
//                       controller: phoneCtrl,
//                       decoration: const InputDecoration(labelText: 'Phone'),
//                     ),
//                     TextFormField(
//                       controller: passwordCtrl,
//                       obscureText: true,
//                       decoration: const InputDecoration(labelText: 'Password'),
//                       validator: (val) =>
//                           val!.length < 6 ? 'Min 6 characters' : null,
//                     ),
//                     // DropdownButtonFormField(
//                     //   value: userType,
//                     //   decoration: const InputDecoration(labelText: 'User Type'),
//                     //   items: ['owner', 'distributor', 'retailer']
//                     //       .map(
//                     //         (e) => DropdownMenuItem(value: e, child: Text(e)),
//                     //       )
//                     //       .toList(),
//                     //   onChanged: (val) => userType = val!,
//                     // ),
//                     TextFormField(
//                       controller: accountCtrl,
//                       decoration: const InputDecoration(
//                         labelText: 'Account Number',
//                       ),
//                     ),
//                     TextFormField(
//                       controller: ifscCtrl,
//                       decoration: const InputDecoration(labelText: 'IFSC Code'),
//                     ),
//                     const SizedBox(height: 16),
//                     DocumentUploadField(
//                       label: "PAN Card",
//                       file: panCardFile,
//                       onPicked: (file) => setState(() => panCardFile = file),
//                     ),
//                     DocumentUploadField(
//                       label: "Aadhaar Card",
//                       file: aadhaarCardFile,
//                       onPicked: (file) =>
//                           setState(() => aadhaarCardFile = file),
//                     ),
//                     DocumentUploadField(
//                       label: "GST Certificate",
//                       file: gstCertFile,
//                       onPicked: (file) => setState(() => gstCertFile = file),
//                     ),
//                     DocumentUploadField(
//                       label: "Company Incorporation",
//                       file: companyIncorpFile,
//                       onPicked: (file) =>
//                           setState(() => companyIncorpFile = file),
//                     ),
//                     DocumentUploadField(
//                       label: "Cancelled Cheque",
//                       file: cancelledChequeFile,
//                       onPicked: (file) =>
//                           setState(() => cancelledChequeFile = file),
//                     ),
//                     DocumentUploadField(
//                       label: "Address Proof",
//                       file: addressProofFile,
//                       onPicked: (file) =>
//                           setState(() => addressProofFile = file),
//                     ),
//                     DocumentUploadField(
//                       label: "Trademark Certificate",
//                       file: trademarkCertFile,
//                       onPicked: (file) =>
//                           setState(() => trademarkCertFile = file),
//                     ),
//                     const SizedBox(height: 24),
//                     ElevatedButton(
//                       onPressed: signupUser,
//                       child: const Text('Sign Up'),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../services/user_service.dart';

import '../home_screen/home_screen.dart';
import '../kyc_screens/KycScreen.dart';
import '../kyc_screens/RejectedKycScreen.dart';
import '../kyc_screens/pending_kyc_screen.dart';
import 'login_screen.dart'; // ✅ import login screen

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _addressController = TextEditingController();
  final _stateController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();

  final _userService = UserService();
  bool _loading = false;
  String? _error;
  bool _obscurePassword = true;

  void _signup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    final result = await _userService.signup(
      UserModel(
        name: _nameController.text.trim(),
        mobile: _mobileController.text.trim(),
        email: _emailController.text.trim(),
        address: _addressController.text.trim().isEmpty
            ? null
            : _addressController.text.trim(),
        state: _stateController.text.trim().isEmpty
            ? null
            : _stateController.text.trim(),
        city: _cityController.text.trim().isEmpty
            ? null
            : _cityController.text.trim(),
        pincode: _pincodeController.text.trim().isEmpty
            ? null
            : _pincodeController.text.trim(),
      ),
      _passwordController.text.trim(),
    );

    setState(() {
      _loading = false;
    });

    if (result != null && result['error'] == null) {
      final kycStatus = result['kycStatus'];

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
    } else {
      setState(() {
        _error = result?['error'] ?? "Signup failed";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // same background
      body: SafeArea(
        child: Stack(
          children: [
            // 🔥 White container filling bottom
            Positioned.fill(
              top: 100,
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (_error != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              _error!,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),

                        const SizedBox(height: 2),

                        // 🔥 Create Account text
                        const Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Name
                        TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: "Name",
                            border: UnderlineInputBorder(),
                          ),
                          validator: (v) =>
                              v!.isEmpty ? "Name is required" : null,
                        ),
                        const SizedBox(height: 10),

                        // Mobile
                        TextFormField(
                          controller: _mobileController,
                          decoration: const InputDecoration(
                            labelText: "Mobile",
                            border: UnderlineInputBorder(),
                          ),
                          validator: (v) =>
                              v!.isEmpty ? "Mobile is required" : null,
                        ),
                        const SizedBox(height: 10),

                        // Email
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: "Email",
                            border: UnderlineInputBorder(),
                          ),
                          validator: (v) => v!.isEmpty || !v.contains("@")
                              ? "Valid email required"
                              : null,
                        ),
                        const SizedBox(height: 10),

                        // Password
                        TextFormField(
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
                          validator: (v) => v!.length < 6
                              ? "Password must be at least 6 chars"
                              : null,
                        ),
                        const SizedBox(height: 10),

                        // Address
                        TextFormField(
                          controller: _addressController,
                          decoration: const InputDecoration(
                            labelText: "Address",
                            border: UnderlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // State
                        TextFormField(
                          controller: _stateController,
                          decoration: const InputDecoration(
                            labelText: "State",
                            border: UnderlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // City
                        TextFormField(
                          controller: _cityController,
                          decoration: const InputDecoration(
                            labelText: "City",
                            border: UnderlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Pincode
                        TextFormField(
                          controller: _pincodeController,
                          decoration: const InputDecoration(
                            labelText: "Pincode",
                            border: UnderlineInputBorder(),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Signup button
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
                                  onPressed: _signup,
                                  child: const Text(
                                    "Sign Up",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.white),
                                  ),
                                ),
                              ),

                        const SizedBox(height: 10),

                        // ✅ Already have account? Login
                        Center(
                          child: TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const LoginScreen()),
                              );
                            },
                            child: const Text(
                              "Already have an account? Login",
                              style: TextStyle(color: Colors.black87),
                            ),
                          ),
                        ),
                      ],
                    ),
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
