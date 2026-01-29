import 'package:flutter/material.dart';

import 'task_input_field.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({
    required this.index,
    required this.titleController,
    required this.descriptionController,
    required this.onTitleChanged,
    required this.onDescriptionChanged,
    required this.onRemove,
    super.key,
  });

  final int index;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final ValueChanged<String> onTitleChanged;
  final ValueChanged<String> onDescriptionChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Task ${index + 1}',
                  style: theme.textTheme.labelMedium,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: onRemove,
                iconSize: 20,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TaskInputField(
            label: 'Task title',
            controller: titleController,
            onChanged: onTitleChanged,
            maxLines: 1,
          ),
          const SizedBox(height: 8),
          TaskInputField(
            label: 'Task description',
            controller: descriptionController,
            onChanged: onDescriptionChanged,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
