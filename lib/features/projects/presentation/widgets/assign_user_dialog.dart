import 'package:flutter/material.dart';

import '../cubit/task_cubit.dart';

class AssignUserDialog extends StatefulWidget {
  const AssignUserDialog({
    required this.taskId,
    required this.taskCubit,
    super.key,
  });

  final int taskId;
  final TaskCubit taskCubit;

  @override
  State<AssignUserDialog> createState() => _AssignUserDialogState();
}

class _AssignUserDialogState extends State<AssignUserDialog> {
  late TextEditingController _userIdController;

  @override
  void initState() {
    super.initState();
    _userIdController = TextEditingController();
  }

  @override
  void dispose() {
    _userIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text('Assign User to Task'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _userIdController,
            decoration: const InputDecoration(
              labelText: 'User ID',
              border: OutlineInputBorder(),
              hintText: 'Enter user ID',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 8),
          Text(
            'Enter the ID of the user to assign to this task',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => _handleAssign(context, theme),
          child: const Text('Assign'),
        ),
      ],
    );
  }

  Future<void> _handleAssign(
    BuildContext context,
    ThemeData theme,
  ) async {
    final userIdText = _userIdController.text.trim();
    if (userIdText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a user ID')),
      );
      return;
    }

    final userId = int.tryParse(userIdText);
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid user ID')),
      );
      return;
    }

    final result = await widget.taskCubit.assignUserToTask(
      userId: userId,
      taskIds: [widget.taskId],
    );

    // Close dialog after API call (success or error)
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    // Show snackbar with result
    if (context.mounted) {
      final success = result['success'] as bool;
      final errorMessage = result['message'] as String?;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? 'User assigned successfully'
                : errorMessage ?? 'Failed to assign user',
          ),
          backgroundColor:
              success ? theme.colorScheme.primary : theme.colorScheme.error,
        ),
      );
    }
  }
}
