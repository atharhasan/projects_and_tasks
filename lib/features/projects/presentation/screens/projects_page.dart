import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/app_injection.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../cubit/project_cubit.dart';
import '../cubit/task_cubit.dart';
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
            return _MessageCentered(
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
              return _MessageCentered(
                title: 'Something went wrong',
                subtitle: state.message ?? 'Unable to load projects',
                actionLabel: 'Retry',
                onAction: projectCubit.loadProjects,
              );
            case ProjectStatus.ready:
              if (state.projects.isEmpty) {
                return const _MessageCentered(
                  title: 'No projects yet',
                  subtitle: 'Tap the + button to add your first project.',
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 16,
                  bottom:
                      88, // Extra space to prevent FAB from blocking last item
                ),
                itemBuilder: (context, index) {
                  final project = state.projects[index];
                  return Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blueAccent.shade200),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.work_outline),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(project.name,
                                style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              'Created ${project.createdAt.toLocal().toString().split('.').first}',
                            ),
                            const SizedBox(height: 4),
                            Text(
                              project.description!,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        const Spacer(),
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert),
                          onSelected: (value) {
                            if (value == 'add_task') {
                              _showAddTaskDialog(context, project.id);
                            } else if (value == 'view_tasks') {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => TasksPage(
                                    projectId: project.id,
                                    projectName: project.name,
                                  ),
                                ),
                              );
                            }
                          },
                          itemBuilder: (BuildContext context) => [
                            const PopupMenuItem<String>(
                              value: 'add_task',
                              child: Row(
                                children: [
                                  Icon(Icons.add_task),
                                  SizedBox(width: 8),
                                  Text('Add Task'),
                                ],
                              ),
                            ),
                            const PopupMenuItem<String>(
                              value: 'view_tasks',
                              child: Row(
                                children: [
                                  Icon(Icons.list_alt),
                                  SizedBox(width: 8),
                                  Text('View All Tasks'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemCount: state.projects.length,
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

  Future<void> _showAddProjectDialog(BuildContext context) async {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final projectCubit = context.read<ProjectCubit>();
    final theme = Theme.of(context);

    // State for managing multiple tasks with unique keys
    final tasksState = <Map<String, dynamic>>[];
    final taskControllers =
        <(TextEditingController, TextEditingController, UniqueKey)>[];

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('New project with tasks'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Project name field
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Project name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Project description field
                    TextField(
                      controller: descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 24),
                    // Tasks section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Tasks (${tasksState.length})',
                          style: theme.textTheme.titleMedium,
                        ),
                        FilledButton.icon(
                          onPressed: () {
                            final titleCtrl = TextEditingController();
                            final descCtrl = TextEditingController();
                            final key = UniqueKey();
                            setState(() {
                              taskControllers.add((titleCtrl, descCtrl, key));
                              tasksState.add({
                                'title': '',
                                'description': '',
                                'status': 'open',
                              });
                            });
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Add Task'),
                        ),
                      ],
                    ),
                    if (tasksState.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      ...List.generate(
                        tasksState.length,
                        (index) {
                          final titleCtrl = taskControllers[index].$1;
                          final descCtrl = taskControllers[index].$2;
                          final key = taskControllers[index].$3;
                          return Padding(
                            key: key,
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Container(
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
                                        onPressed: () {
                                          setState(() {
                                            tasksState.removeAt(index);
                                            taskControllers.removeAt(index);
                                          });
                                        },
                                        iconSize: 20,
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  TextField(
                                    controller: titleCtrl,
                                    decoration: const InputDecoration(
                                      labelText: 'Task title',
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                    onChanged: (value) {
                                      tasksState[index]['title'] = value;
                                    },
                                  ),
                                  const SizedBox(height: 8),
                                  TextField(
                                    controller: descCtrl,
                                    decoration: const InputDecoration(
                                      labelText: 'Task description',
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                    maxLines: 2,
                                    onChanged: (value) {
                                      tasksState[index]['description'] = value;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () async {
                    final name = nameController.text.trim();
                    final description = descriptionController.text.trim();
                    if (name.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Please enter a project name')),
                      );
                      return;
                    }
                    if (description.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content:
                                Text('Please enter a project description')),
                      );
                      return;
                    }

                    // Validate all tasks have titles
                    if (tasksState.isNotEmpty) {
                      for (var task in tasksState) {
                        if ((task['title'] as String).isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('All tasks must have a title')),
                          );
                          return;
                        }
                        if ((task['description'] as String).isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content:
                                    Text('All tasks must have a description')),
                          );
                          return;
                        }
                      }
                    }

                    final project =
                        await projectCubit.createProjectWithTasksMethod(
                      name: name,
                      description: description,
                      tasks: tasksState,
                    );

                    if (project != null && context.mounted) {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              'Created project "${project.name}" with ${tasksState.length} task(s)'),
                          backgroundColor: theme.colorScheme.primary,
                        ),
                      );
                    } else if (context.mounted) {
                      final errorMessage = projectCubit.state.message;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:
                              Text(errorMessage ?? 'Failed to create project'),
                          backgroundColor: theme.colorScheme.error,
                        ),
                      );
                    }
                  },
                  child: const Text('Create'),
                ),
              ],
            );
          },
        );
      },
    );

    // Dispose controllers after dialog animation completes
    await Future.delayed(const Duration(milliseconds: 300));
    nameController.dispose();
    descriptionController.dispose();
    for (var (titleCtrl, descCtrl, _) in taskControllers) {
      titleCtrl.dispose();
      descCtrl.dispose();
    }
  }

  Future<void> _showAddTaskDialog(
      BuildContext context, String projectId) async {
    final taskTitleController = TextEditingController();
    final taskDescriptionController = TextEditingController();
    final taskCubit = getIt<TaskCubit>()..bindProject(projectId);
    final theme = Theme.of(context);

    await showDialog<void>(
      context: context,
      builder: (context) {
        return BlocProvider<TaskCubit>.value(
          value: taskCubit,
          child: AlertDialog(
            title: const Text('Add Task'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: taskTitleController,
                  decoration: const InputDecoration(
                    labelText: 'Task title',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: taskDescriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Task description',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  final title = taskTitleController.text.trim();
                  final description = taskDescriptionController.text.trim();
                  if (title.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter a task title'),
                      ),
                    );
                    return;
                  }
                  if (description.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter a task description'),
                      ),
                    );
                    return;
                  }
                  final tasks = await taskCubit.addTasks([
                    {
                      'title': title,
                      'description': description,
                      'status': 'open',
                    }
                  ]);
                  if (tasks != null && context.mounted) {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Added task "${tasks.first.title}"'),
                        backgroundColor: theme.colorScheme.primary,
                      ),
                    );
                  } else if (context.mounted) {
                    final errorMessage = taskCubit.state.message;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(errorMessage ?? 'Failed to add task'),
                        backgroundColor: theme.colorScheme.error,
                      ),
                    );
                  }
                },
                child: const Text('Add'),
              ),
            ],
          ),
        );
      },
    );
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
