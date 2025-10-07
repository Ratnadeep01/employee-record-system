import 'package:flutter/material.dart';

class ActiveStatusSwitch extends StatelessWidget {
  final bool value;
  final Function(bool) onChanged;
  final String title;

  const ActiveStatusSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.title = "Is Active with Company?",
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      value: value,
      activeColor: Colors.greenAccent,
      onChanged: onChanged,
      tileColor: Colors.white12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
