import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/task.dart';
import '../cubit/task_cubit.dart';

class TaskActionButtons extends StatelessWidget {
  const TaskActionButtons({
    required this.task,
    required this.onAssignUser,
    super.key,
  });

  final Task task;
  final VoidCallback onAssignUser;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (task.status.toLowerCase() == 'open')
          FilledButton.icon(
            onPressed: () => _handleMarkComplete(context),
            icon: const Icon(Icons.check_circle_outline, size: 18),
            label: const Text('Mark Complete'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
            ),
          ),
        task.assignedUserId != null
            ? OutlinedButton.icon(
                onPressed: null,
                icon: const Icon(Icons.check_circle, size: 18),
                label: const Text('Assigned'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              )
            : OutlinedButton.icon(
                onPressed: task.status.toLowerCase() == 'completed'
                    ? null
                    : onAssignUser,
                icon: const Icon(Icons.person_add, size: 18),
                label: const Text('Assign User'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
      ],
    );
  }

  Future<void> _handleMarkComplete(BuildContext context) async {
    final success = await context.read<TaskCubit>().updateTaskStatus(
          taskId: task.id,
          status: 'completed',
        );
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? 'Task marked as completed'
                : 'Failed to update task status',
          ),
          backgroundColor: success
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.error,
        ),
      );
    }
  }
}
