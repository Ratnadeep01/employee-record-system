import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/employeeModel.dart';
import '../services/employeeService.dart';
import '../widgets/activeStatusWidget.dart';
import '../widgets/customTextFieldWidget.dart';
import '../widgets/dataPickerWidget.dart';

class AddEmployeePage extends StatefulWidget {
  const AddEmployeePage({super.key});

  @override
  State<AddEmployeePage> createState() => _AddEmployeePageState();
}

class _AddEmployeePageState extends State<AddEmployeePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _roleController = TextEditingController();
  DateTime? _joiningDate;
  bool _isActive = false;
  bool _isLoading = false;

  void _submitForm() async {
    if (_formKey.currentState!.validate() && _joiningDate != null) {
      setState(() {
        _isLoading = true;
      });
      try {
        final employee = Employee(
          name: _nameController.text.trim(),
          role: _roleController.text.trim(),
          joiningDate: _joiningDate!.toIso8601String().split('T')[0],
          isActive: _isActive,
        );
        final success = await EmployeeService.addEmployee(employee);
        setState(() {
          _isLoading = false;
        });
        context.go('/employeeRecords');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(success), backgroundColor: Colors.greenAccent),
        );
      } catch (e) {
        setState(() {
          _isLoading = false;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(e.toString())));
        });
      }
    } else if (_joiningDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text("Please select a joining date"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Employee"), centerTitle: true),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: Colors.white))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextField(
                      controller: _nameController,
                      labelText: "Employee Name",
                      hintText: "Enter full name",
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Name cannot be empty";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: _roleController,
                      labelText: "Role",
                      hintText: "Enter employee role (e.g. Developer)",
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Role cannot be empty";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 15),
                    DatePickerTile(
                      selectedDate: _joiningDate,
                      onDatePicked: (pickedDate) {
                        setState(() => _joiningDate = pickedDate);
                      },
                    ),
                    const SizedBox(height: 15),

                    ActiveStatusSwitch(
                      value: _isActive,
                      onChanged: (val) => setState(() => _isActive = val),
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton(
                      onPressed: _submitForm,
                      child: const Text("Submit"),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
