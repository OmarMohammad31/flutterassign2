import 'package:flutter/material.dart';
import 'screens/signup_screen1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lavender Community',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F3FF),
        fontFamily: 'SF Pro',
      ),
      home: const SignUpScreenV1(),
    );
  }
}