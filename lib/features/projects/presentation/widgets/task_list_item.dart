import 'package:flutter/material.dart';

import '../../domain/entities/task.dart';
import 'task_action_buttons.dart';
import 'task_status_badge.dart';

class TaskListItem extends StatelessWidget {
  const TaskListItem({
    required this.task,
    required this.onAssignUser,
    super.key,
  });

  final Task task;
  final VoidCallback onAssignUser;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueAccent.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  task.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              TaskStatusBadge(status: task.status),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            task.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          TaskActionButtons(
            task: task,
            onAssignUser: onAssignUser,
          ),
        ],
      ),
    );
  }
}
