import 'package:employee_record_system/models/employeeModel.dart';
import 'package:employee_record_system/services/employeeService.dart';
import 'package:flutter/material.dart';

import '../widgets/employeeCardWidget.dart';

class EmployeeRecordPage extends StatefulWidget {
  const EmployeeRecordPage({super.key});

  @override
  State<EmployeeRecordPage> createState() => _EmployeeRecordPageState();
}

class _EmployeeRecordPageState extends State<EmployeeRecordPage> {
  int _calculateYears(String joiningDate) {
    final joining_date = DateTime.parse(joiningDate);
    final current_date = DateTime.now();
    final diff = current_date.difference(joining_date);
    return (diff.inDays / 365).floor();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      appBar: AppBar(title: const Text("Employee Records"), centerTitle: true),
      body: FutureBuilder(
        future: EmployeeService.getEmployees(),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.tealAccent),
            );
          } else if (asyncSnapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${asyncSnapshot.error}',
                style: const TextStyle(color: Colors.redAccent),
              ),
            );
          }
          final employees = asyncSnapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: employees.length,
            itemBuilder: (context, index) {
              Employee emp = employees[index];
              final years = _calculateYears(emp.joiningDate);
              return EmployeeCard(emp: emp, years: years);
            },
          );
        },
      ),
    );
  }
}
