import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/address_controller.dart';
import 'controllers/cart_controller.dart';
import 'screens/home_screen/home_screen.dart';
import 'screens/loginscrens/login_screen.dart';
// import 'screens/loginscrens/signin_screen.dart';
// import 'screens/loginscrens/signup_screen.dart';
import 'screens/splash_screens/splash_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartController()),
        ChangeNotifierProvider(create: (_) => AddressController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopping App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Gilroy',
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SplashScreen(),
      routes: {
        '/home': (_) => const HomeScreen(), 
        // '/signin': (_) => const SignInScreen(),
        // '/signup': (_) => const SignUpScreen(),
        // '/login': (_) => const SignInScreen(),
        "/login": (_) => const LoginScreen(),
    
      },
    );
  }
}
