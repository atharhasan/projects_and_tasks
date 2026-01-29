import 'package:flutter/material.dart';

import '../../domain/entities/task.dart';
import 'message_centered.dart';
import 'task_list_item.dart';

class TasksList extends StatelessWidget {
  const TasksList({
    required this.tasks,
    required this.onAssignUser,
    super.key,
  });

  final List<Task> tasks;
  final Function(int taskId) onAssignUser;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const MessageCentered(
        title: 'No tasks yet',
        subtitle: 'Add tasks to this project to get started.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskListItem(
          task: task,
          onAssignUser: () => onAssignUser(task.id),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemCount: tasks.length,
    );
  }
}
