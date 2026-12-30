import 'package:flutter/material.dart';

const applicationPrimaryColor = Color(0xFF4A2B0B);
const applicationMutedColor = Color(0xFF817568);
const applicationLineColor = Color(0xFFECE8E4);
const applicationAvatarBackgroundColor = Color(0xFFF5F0EB);

ThemeData getApplicationTheme() {
  return ThemeData(
    primaryColor: applicationPrimaryColor,
    colorScheme: ColorScheme.fromSeed(seedColor: applicationPrimaryColor)
        .copyWith(
          primary: applicationPrimaryColor,
          secondary: applicationPrimaryColor,
        ),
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
      style: OutlinedButton.styleFrom(
        foregroundColor: applicationPrimaryColor,
        disabledForegroundColor: applicationPrimaryColor,
        side: const BorderSide(color: applicationPrimaryColor),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: applicationLineColor),
        borderRadius: BorderRadius.circular(4),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: applicationPrimaryColor),
        borderRadius: BorderRadius.circular(4),
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? applicationPrimaryColor
            : applicationMutedColor;
      }),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: applicationPrimaryColor,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: applicationPrimaryColor,
      unselectedItemColor: applicationMutedColor,
      elevation: 4,
    ),
  );
}
