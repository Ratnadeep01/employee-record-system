import 'package:employee_record_system/models/employeeModel.dart';
import 'package:flutter/material.dart';

class EmployeeCard extends StatelessWidget {
  final Employee emp;
  final int years;

  const EmployeeCard({super.key, required this.emp, required this.years});

  @override
  Widget build(BuildContext context) {
    final bool highlight = emp.isActive && years >= 5;

    final Color cardColor = highlight
        ? const Color(0xFF12372A)
        : const Color(0xFF1E1E1E);

    final Color borderColor = highlight
        ? Colors.tealAccent.withOpacity(0.7)
        : Colors.white12;

    return Card(
      color: cardColor,
      elevation: highlight ? 6 : 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: borderColor, width: 1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        title: Text(
          emp.name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              emp.role,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              emp.isActive ? "Active Employee" : "Inactive",
              style: TextStyle(
                color: emp.isActive
                    ? Colors.tealAccent.shade200
                    : Colors.redAccent.shade100,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: highlight
                ? Colors.tealAccent.withOpacity(0.2)
                : Colors.white10,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            "$years yrs",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
