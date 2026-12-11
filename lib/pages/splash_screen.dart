
import 'package:flutter/material.dart';
import 'dart:async';
import 'onboarding_pages.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  final Color brown = const Color(0xFF4A2B0B);

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingPages(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.palette_outlined,
              size: 100,
              color: Color(0xFF4A2B0B),
            ),

            const SizedBox(height: 20),

            const Text(
              'AGMS Mobile',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A2B0B),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Art Gallery Management System',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 40),

            const CircularProgressIndicator(
              color: Color(0xFF4A2B0B),
            ),

          ],
        ),
      ),
    );
  }
}
