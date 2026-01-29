import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/app_injection.dart';
import '../cubit/task_cubit.dart';
import '../widgets/widgets.dart';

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
              return MessageCentered(
                title: 'Something went wrong',
                subtitle: state.message ?? 'Unable to load tasks',
                actionLabel: 'Retry',
                onAction: () => context.read<TaskCubit>().loadTasks(),
              );
            case TaskStatus.ready:
              return TasksList(
                tasks: state.tasks,
                onAssignUser: (taskId) =>
                    _showAssignUserDialog(context, taskId),
              );
            case TaskStatus.idle:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  void _showAssignUserDialog(BuildContext context, int taskId) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AssignUserDialog(
          taskId: taskId,
          taskCubit: context.read<TaskCubit>(),
        );
      },
    );
  }
}
