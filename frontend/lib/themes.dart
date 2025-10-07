import 'package:employee_record_system/themes/appButtonTheme.dart';
import 'package:employee_record_system/themes/appCardTheme.dart';
import 'package:flutter/material.dart';

class AppThemes {
  AppThemes._();

  static ThemeData appTheme = ThemeData(
    brightness: Brightness.dark,
    elevatedButtonTheme: AppButtonTheme.appButtonTheme,
    cardTheme: AppCardTheme.appCardTheme,
  );
}
