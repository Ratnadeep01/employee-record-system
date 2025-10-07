import 'package:employee_record_system/themes.dart';
import 'package:flutter/material.dart';

import 'routes.dart';

class EmployeeSystem extends StatelessWidget {
  const EmployeeSystem({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: Routes.goRouter,
      theme: AppThemes.appTheme,
      debugShowCheckedModeBanner: false,
    );
  }
}
