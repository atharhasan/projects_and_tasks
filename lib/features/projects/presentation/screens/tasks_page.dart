import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/app_injection.dart';
import '../cubit/task_cubit.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({
    super.key,
    required this.projectId,
    required this.projectName,
  });

  final String projectId;
  final String projectName;

  @override
  Widget build(BuildContext context) {
    // Create a new TaskCubit instance for this page
    final taskCubit = getIt<TaskCubit>()..bindProject(projectId);
    return BlocProvider<TaskCubit>.value(
      value: taskCubit,
      child: _TasksPageContent(projectName: projectName),
    );
  }
}

class _TasksPageContent extends StatelessWidget {
  const _TasksPageContent({required this.projectName});

  final String projectName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$projectName - Tasks'),
      ),
      body: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          switch (state.status) {
            case TaskStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case TaskStatus.error:
              return _MessageCentered(
                title: 'Something went wrong',
                subtitle: state.message ?? 'Unable to load tasks',
                actionLabel: 'Retry',
                onAction: () => context.read<TaskCubit>().loadTasks(),
              );
            case TaskStatus.ready:
              if (state.tasks.isEmpty) {
                return const _MessageCentered(
                  title: 'No tasks yet',
                  subtitle: 'Add tasks to this project to get started.',
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final task = state.tasks[index];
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
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: task.status.toLowerCase() == 'completed'
                                    ? Colors.blue.shade100
                                    : task.status.toLowerCase() == 'open'
                                        ? Colors.green.shade100
                                        : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                task.status,
                                style: TextStyle(
                                  color:
                                      task.status.toLowerCase() == 'completed'
                                          ? Colors.blue.shade900
                                          : task.status.toLowerCase() == 'open'
                                              ? Colors.green.shade900
                                              : Colors.grey.shade900,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          task.description,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (task.status.toLowerCase() == 'open')
                              FilledButton.icon(
                                onPressed: () async {
                                  final success = await context
                                      .read<TaskCubit>()
                                      .updateTaskStatus(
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
                                            ? Theme.of(context)
                                                .colorScheme
                                                .primary
                                            : Theme.of(context)
                                                .colorScheme
                                                .error,
                                      ),
                                    );
                                  }
                                },
                                icon: const Icon(Icons.check_circle_outline,
                                    size: 18),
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
                                    icon: const Icon(Icons.check_circle,
                                        size: 18),
                                    label: const Text('Assigned'),
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                    ),
                                  )
                                : OutlinedButton.icon(
                                    onPressed: () {
                                      _showAssignUserDialog(context, task.id);
                                    },
                                    icon:
                                        const Icon(Icons.person_add, size: 18),
                                    label: const Text('Assign User'),
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                    ),
                                  ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemCount: state.tasks.length,
              );
            case TaskStatus.idle:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Future<void> _showAssignUserDialog(BuildContext context, int taskId) async {
    final userIdController = TextEditingController();
    final taskCubit = context.read<TaskCubit>();
    final theme = Theme.of(context);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Assign User to Task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: userIdController,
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
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final userIdText = userIdController.text.trim();
                if (userIdText.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter a user ID')),
                  );
                  return;
                }
                final userId = int.tryParse(userIdText);
                if (userId == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Please enter a valid user ID')),
                  );
                  return;
                }

                final success = await taskCubit.assignUserToTask(
                  userId: userId,
                  taskIds: [taskId],
                );

                // Close dialog after API call (success or error)
                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }

                // Show snackbar with result
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        success
                            ? 'User assigned successfully'
                            : 'Failed to assign user',
                      ),
                      backgroundColor: success
                          ? theme.colorScheme.primary
                          : theme.colorScheme.error,
                    ),
                  );
                }
              },
              child: const Text('Assign'),
            ),
          ],
        );
      },
    );

    // Dispose controller after dialog closes and animation completes
    await Future.delayed(const Duration(milliseconds: 300));
    userIdController.dispose();
  }
}

class _MessageCentered extends StatelessWidget {
  const _MessageCentered({
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              FilledButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
