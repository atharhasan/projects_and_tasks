import 'package:flutter/material.dart';

import '../cubit/project_cubit.dart';
import 'task_input_field.dart';
import 'task_item.dart';

class AddProjectDialog extends StatefulWidget {
  const AddProjectDialog({
    required this.projectCubit,
    super.key,
  });

  final ProjectCubit projectCubit;

  @override
  State<AddProjectDialog> createState() => _AddProjectDialogState();
}

class _AddProjectDialogState extends State<AddProjectDialog> {
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late List<Map<String, dynamic>> _tasksState;
  late List<(TextEditingController, TextEditingController, UniqueKey)>
      _taskControllers;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _descriptionController = TextEditingController();
    _tasksState = [];
    _taskControllers = [];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    for (var (titleCtrl, descCtrl, _) in _taskControllers) {
      titleCtrl.dispose();
      descCtrl.dispose();
    }
    super.dispose();
  }

  void _addTask() {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final key = UniqueKey();
    setState(() {
      _taskControllers.add((titleCtrl, descCtrl, key));
      _tasksState.add({
        'title': '',
        'description': '',
        'status': 'open',
      });
    });
  }

  void _removeTask(int index) {
    setState(() {
      _tasksState.removeAt(index);
      _taskControllers.removeAt(index);
    });
  }

  String? _validateInputs() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      return 'Please enter a project name';
    }

    final description = _descriptionController.text.trim();
    if (description.isEmpty) {
      return 'Please enter a project description';
    }

    if (_tasksState.isNotEmpty) {
      for (var task in _tasksState) {
        if ((task['title'] as String).isEmpty) {
          return 'All tasks must have a title';
        }
        if ((task['description'] as String).isEmpty) {
          return 'All tasks must have a description';
        }
      }
    }

    return null;
  }

  Future<void> _handleCreateProject() async {
    final validationError = _validateInputs();
    if (validationError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(validationError)),
      );
      return;
    }

    final name = _nameController.text.trim();
    final description = _descriptionController.text.trim();
    final theme = Theme.of(context);

    final project = await widget.projectCubit.createProjectWithTasksMethod(
      name: name,
      description: description,
      tasks: _tasksState,
    );

    if (project != null && mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Created project "${project.name}" with ${_tasksState.length} task(s)'),
          backgroundColor: theme.colorScheme.primary,
        ),
      );
    } else if (mounted) {
      final errorMessage = widget.projectCubit.state.message;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage ?? 'Failed to create project'),
          backgroundColor: theme.colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text('New project with tasks'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TaskInputField(
              label: 'Project name',
              controller: _nameController,
              onChanged: (_) {},
              maxLines: 1,
            ),
            const SizedBox(height: 16),
            TaskInputField(
              label: 'Description',
              controller: _descriptionController,
              onChanged: (_) {},
              maxLines: 2,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Tasks (${_tasksState.length})',
                  style: theme.textTheme.titleMedium,
                ),
                FilledButton.icon(
                  onPressed: _addTask,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Task'),
                ),
              ],
            ),
            if (_tasksState.isNotEmpty) ...[
              const SizedBox(height: 16),
              ...List.generate(
                _tasksState.length,
                (index) {
                  final titleCtrl = _taskControllers[index].$1;
                  final descCtrl = _taskControllers[index].$2;
                  final key = _taskControllers[index].$3;
                  return Padding(
                    key: key,
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TaskItem(
                      index: index,
                      titleController: titleCtrl,
                      descriptionController: descCtrl,
                      onTitleChanged: (value) {
                        _tasksState[index]['title'] = value;
                      },
                      onDescriptionChanged: (value) {
                        _tasksState[index]['description'] = value;
                      },
                      onRemove: () => _removeTask(index),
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
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _handleCreateProject,
          child: const Text('Create'),
        ),
      ],
    );
  }
}
