import 'dart:convert';

import 'package:employee_record_system/models/employeeModel.dart';
import 'package:http/http.dart' as http;

class EmployeeRepo {
  final String _baseUrl = 'http://192.168.29.83:8080/api';

  Future<String> postEmployee(Employee employee) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/postEmployee'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(employee.toMap()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.body;
    } else {
      throw Exception(
        'Server error: ${response.statusCode} - ${response.body}',
      );
    }
  }

  Future<List<Employee>> getEmployees() async {
    final response = await http.get(Uri.parse('$_baseUrl/getEmployees'));
    final List<Map<String, dynamic>> responseList = (jsonDecode(
      response.body,
    )).cast<Map<String, dynamic>>();
    return responseList.map((dataMap) => Employee.fromMap(dataMap)).toList();
  }
}
