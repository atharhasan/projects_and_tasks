import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/assign_user_to_tasks.dart';
import '../../domain/usecases/change_task_status.dart';
import '../../domain/usecases/create_tasks.dart';
import '../../domain/usecases/get_project_tasks.dart';

enum TaskStatus { idle, loading, ready, error }

class TaskState {
  const TaskState({
    this.status = TaskStatus.idle,
    this.tasks = const <Task>[],
    this.message,
  });

  final TaskStatus status;
  final List<Task> tasks;
  final String? message;

  TaskState copyWith({
    TaskStatus? status,
    List<Task>? tasks,
    String? message,
  }) {
    return TaskState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      message: message,
    );
  }
}

class TaskCubit extends Cubit<TaskState> {
  TaskCubit({
    required this.createTasks,
    required this.getProjectTasks,
    required this.assignUserToTasks,
    required this.changeTaskStatus,
  }) : super(const TaskState());

  final CreateTasksUseCase createTasks;
  final GetProjectTasksUseCase getProjectTasks;
  final AssignUserToTasksUseCase assignUserToTasks;
  final ChangeTaskStatusUseCase changeTaskStatus;

  String? _projectId;

  void bindProject(String projectId) {
    _projectId = projectId;
    loadTasks();
  }

  Future<void> loadTasks() async {
    if (_projectId == null) {
      return;
    }
    emit(state.copyWith(status: TaskStatus.loading, message: null));
    try {
      final tasks = await getProjectTasks(_projectId!);
      emit(TaskState(status: TaskStatus.ready, tasks: tasks));
    } catch (error) {
      final message =
          error is AppException ? error.message : 'Unable to load tasks';
      emit(TaskState(status: TaskStatus.error, message: message));
    }
  }

  Future<List<Task>?> addTasks(List<Map<String, String>> tasksToAdd) async {
    if (_projectId == null || _projectId!.isEmpty) {
      emit(TaskState(status: TaskStatus.error, message: 'Missing project'));
      return null;
    }
    try {
      final newTasks = await createTasks(
        projectId: _projectId!,
        tasks: tasksToAdd,
      );
      final updated = List<Task>.from(state.tasks)..addAll(newTasks);
      emit(state.copyWith(status: TaskStatus.ready, tasks: updated));
      return newTasks;
    } catch (error) {
      final message =
          error is AppException ? error.message : 'Unable to create tasks';
      emit(state.copyWith(status: TaskStatus.error, message: message));
      return null;
    }
  }

  Future<Map<String, dynamic>> assignUserToTask({
    required int userId,
    required List<int> taskIds,
  }) async {
    try {
      await assignUserToTasks(userId: userId, taskIds: taskIds);
      // Reload tasks to get updated assignments from API
      await loadTasks();
      return {'success': true};
    } catch (error) {
      // Don't change status to error - just return error details
      // This prevents the task list from being replaced with error screen
      final message =
          error is AppException ? error.message : 'Unable to assign user';
      return {'success': false, 'message': message};
    }
  }

  Future<bool> updateTaskStatus({
    required int taskId,
    required String status,
  }) async {
    emit(state.copyWith(status: TaskStatus.loading, message: null));
    try {
      await changeTaskStatus(taskId: taskId, status: status);
      // Reload tasks to get updated status from API
      await loadTasks();
      return true;
    } catch (error) {
      final message = error is AppException
          ? error.message
          : 'Unable to update task status';
      emit(state.copyWith(status: TaskStatus.error, message: message));
      return false;
    }
  }

  void reset() {
    emit(const TaskState());
    _projectId = null;
  }
}
