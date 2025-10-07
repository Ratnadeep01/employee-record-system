import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DatePickerTile extends StatelessWidget {
  final DateTime? selectedDate;
  final Function(DateTime) onDatePicked;
  final String labelText;

  const DatePickerTile({
    super.key,
    required this.selectedDate,
    required this.onDatePicked,
    this.labelText = "Select Joining Date",
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.white12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Text(
        selectedDate == null
            ? labelText
            : "Joining Date: ${DateFormat('yyyy-MM-dd').format(selectedDate!)}",
        style: const TextStyle(color: Colors.white),
      ),
      trailing: const Icon(Icons.calendar_today, color: Colors.white70),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: selectedDate ?? DateTime.now(),
          firstDate: DateTime(1990),
          lastDate: DateTime.now(),
        );
        if (picked != null) {
          onDatePicked(picked);
        }
      },
    );
  }
}
