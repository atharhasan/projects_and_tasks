import 'package:flutter/material.dart';

class TaskInputField extends StatelessWidget {
  const TaskInputField({
    required this.label,
    required this.controller,
    required this.onChanged,
    this.maxLines = 2,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
      maxLines: maxLines,
      onChanged: onChanged,
    );
  }
}
