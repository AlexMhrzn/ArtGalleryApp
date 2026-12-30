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
      elevation: 4,
      shadowColor: Colors.black,
      titleTextStyle: TextStyle(fontSize: 16, color: Colors.white),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: applicationPrimaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    ),
  );
}
