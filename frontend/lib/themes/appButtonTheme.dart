import 'package:flutter/material.dart';

class AppButtonTheme {
  AppButtonTheme._();

  static ElevatedButtonThemeData appButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      minimumSize: const Size(double.infinity, 50),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
    ),
  );
}
