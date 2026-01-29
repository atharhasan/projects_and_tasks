import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/app_injection.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../cubit/project_cubit.dart';
import '../cubit/task_cubit.dart';
import '../widgets/widgets.dart';
import 'tasks_page.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Use BlocProvider.value to provide existing singleton cubits
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: getIt<AuthCubit>()),
        BlocProvider<ProjectCubit>.value(value: getIt<ProjectCubit>()),
      ],
      child: const _ProjectsPageContent(),
    );
  }
}

class _ProjectsPageContent extends StatefulWidget {
  const _ProjectsPageContent();

  @override
  State<_ProjectsPageContent> createState() => _ProjectsPageContentState();
}

class _ProjectsPageContentState extends State<_ProjectsPageContent> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = context.read<AuthCubit>().state.user;
      if (user != null) {
        context.read<ProjectCubit>().bindUser(user.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthCubit>().state;
    final projectCubit = context.read<ProjectCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () async {
              await context.read<AuthCubit>().reset();
              projectCubit.reset();
              // Clear all TaskCubit instances from GetIt
              if (getIt.isRegistered<TaskCubit>()) {
                getIt.unregister<TaskCubit>();
              }
              if (context.mounted) {
                Navigator.of(context).pushReplacementNamed('/login');
              }
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: BlocBuilder<ProjectCubit, ProjectState>(
        builder: (context, state) {
          final user = authState.user;
          if (user == null) {
            return MessageCentered(
              title: 'Session ended',
              subtitle: 'Please login again to view your projects.',
              actionLabel: 'Go to login',
              onAction: () =>
                  Navigator.of(context).pushReplacementNamed('/login'),
            );
          }

          switch (state.status) {
            case ProjectStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case ProjectStatus.error:
              return MessageCentered(
                title: 'Something went wrong',
                subtitle: state.message ?? 'Unable to load projects',
                actionLabel: 'Retry',
                onAction: projectCubit.loadProjects,
              );
            case ProjectStatus.ready:
              return ProjectsList(
                projects: state.projects,
                onAddProject: () => _showAddProjectDialog(context),
                onAddTask: (projectId) =>
                    _showAddTaskDialog(context, projectId),
                onViewTasks: (projectId, projectName) {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => TasksPage(
                        projectId: projectId,
                        projectName: projectName,
                      ),
                    ),
                  );
                },
              );
            case ProjectStatus.idle:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddProjectDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddProjectDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AddProjectDialog(
          projectCubit: context.read<ProjectCubit>(),
        );
      },
    );
  }

  void _showAddTaskDialog(BuildContext context, String projectId) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AddTaskDialog(projectId: projectId);
      },
    );
  }
}
