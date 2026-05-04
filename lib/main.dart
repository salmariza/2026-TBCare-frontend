import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primaryColor: const Color(0xFF285A48),
        scaffoldBackgroundColor: const Color(0xFF091413),
        fontFamily: 'Poppins',
      ),

      home: const SplashScreen(),
    );
  }
}
