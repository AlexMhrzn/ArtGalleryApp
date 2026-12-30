import 'package:flutter/material.dart';

const applicationPrimaryColor = Color(0xFF4A2B0B);

ThemeData getApplicationTheme() {
  return ThemeData(
    primaryColor: applicationPrimaryColor,
    scaffoldBackgroundColor: Colors.white,
    useMaterial3: false,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: applicationPrimaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
      shadowColor: Colors.black,
      titleTextStyle: TextStyle(
        fontSize: 16,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: applicationPrimaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: applicationPrimaryColor),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(foregroundColor: applicationPrimaryColor),
    ),
  );
}
