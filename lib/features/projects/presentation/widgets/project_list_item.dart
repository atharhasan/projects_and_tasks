import 'package:flutter/material.dart';

import '../../domain/entities/project.dart';

class ProjectListItem extends StatelessWidget {
  const ProjectListItem({
    required this.project,
    required this.onAddTask,
    required this.onViewTasks,
    super.key,
  });

  final Project project;
  final VoidCallback onAddTask;
  final VoidCallback onViewTasks;

  @override
  Widget build(BuildContext context) {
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Created ${project.createdAt.toLocal().toString().split('.').first}',
                ),
                const SizedBox(height: 4),
                Text(
                  project.description ?? '',
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'add_task') {
                onAddTask();
              } else if (value == 'view_tasks') {
                onViewTasks();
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
  }
}
