import 'package:artgallery/pages/dashboard_pages.dart';
import 'package:artgallery/pages/login_pages.dart';
import 'package:artgallery/pages/onboarding_pages.dart';
import 'package:artgallery/pages/signup_pages.dart';
import 'package:artgallery/pages/splash_screen.dart';
import 'package:artgallery/theme/theme_data.dart';
import 'package:flutter/material.dart';

class AGMSApp extends StatelessWidget {
  const AGMSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AGMS Mobile',
      theme: getApplicationTheme(),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingPages(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}
