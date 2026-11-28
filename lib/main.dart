import 'package:flutter/material.dart';

import 'screens/onboarding_screen.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islami',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'JannaLT',
        scaffoldBackgroundColor: const Color(0xFF202020),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE2BE7F),
          brightness: Brightness.dark,
          surface: const Color(0xFF202020),
        ),
      ),
      home: const OnboardingScreen(),
    );
  }
}
