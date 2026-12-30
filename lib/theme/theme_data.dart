import 'package:flutter/material.dart';

const applicationPrimaryColor = Color(0xFF4A2B0B);
const applicationMutedColor = Color(0xFF817568);
const applicationLineColor = Color(0xFFECE8E4);
const applicationAvatarBackgroundColor = Color(0xFFF5F0EB);

ThemeData getApplicationTheme() {
  return ThemeData(
    primarySwatch: Colors.brown,
    primaryColor: applicationPrimaryColor,
    scaffoldBackgroundColor: Colors.white,
    useMaterial3: false,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: applicationPrimaryColor,
      foregroundColor: Colors.white,
      elevation: 1,
      titleTextStyle: TextStyle(
        fontFamily: 'OpenSans',
        fontStyle: FontStyle.italic,
        fontSize: 18,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: applicationPrimaryColor,
        foregroundColor: Colors.white,
        elevation: 1,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        textStyle: const TextStyle(
          fontFamily: 'OpenSansCondensed',
          fontStyle: FontStyle.italic,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: applicationPrimaryColor,
        textStyle: const TextStyle(
          fontFamily: 'OpenSansSemiCondensed',
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: applicationPrimaryColor,
        side: const BorderSide(color: applicationPrimaryColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFFCFAF9),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: applicationLineColor),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: applicationPrimaryColor,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: applicationPrimaryColor,
      unselectedItemColor: applicationMutedColor,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
      elevation: 3,
    ),
  );
}
