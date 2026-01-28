import '../entities/task.dart';

abstract class TaskRepository {
  Future<List<Task>> createTasks({
    required String projectId,
    required List<Map<String, String>> tasks,
  });

  Future<List<Task>> getProjectTasks(String projectId);

  Future<List<Task>> assignUserToTasks({
    required int userId,
    required List<int> taskIds,
  });

  Future<Task> changeTaskStatus({
    required int taskId,
    required String status,
  });
}
