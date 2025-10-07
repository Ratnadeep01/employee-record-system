import 'package:employee_record_system/models/employeeModel.dart';
import 'package:employee_record_system/repositories/employeeRepo.dart';

class EmployeeService {
  static final EmployeeRepo _repo = EmployeeRepo();

  static Future<String> addEmployee(Employee employee) async {
    return await _repo.postEmployee(employee);
  }

  static Future<List<Employee>> getEmployees() async {
    return await _repo.getEmployees();
  }
}
