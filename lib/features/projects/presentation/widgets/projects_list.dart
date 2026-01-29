import 'package:flutter/material.dart';

import 'message_centered.dart';
import 'project_list_item.dart';

class ProjectsList extends StatelessWidget {
  const ProjectsList({
    required this.projects,
    required this.onAddProject,
    required this.onAddTask,
    required this.onViewTasks,
    super.key,
  });

  final List<dynamic> projects;
  final VoidCallback onAddProject;
  final Function(String) onAddTask;
  final Function(String, String) onViewTasks;

  @override
  Widget build(BuildContext context) {
    if (projects.isEmpty) {
      return const MessageCentered(
        title: 'No projects yet',
        subtitle: 'Tap the + button to add your first project.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: 88,
      ),
      itemBuilder: (context, index) {
        final project = projects[index];
        return ProjectListItem(
          project: project,
          onAddTask: () => onAddTask(project.id),
          onViewTasks: () => onViewTasks(project.id, project.name),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemCount: projects.length,
    );
  }
}
