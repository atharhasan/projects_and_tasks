import '../entities/task.dart';
import '../repositories/task_repository.dart';

class AssignUserToTasksUseCase {
  const AssignUserToTasksUseCase(this.repository);

  final TaskRepository repository;

  Future<List<Task>> call({
    required int userId,
    required List<int> taskIds,
  }) {
    return repository.assignUserToTasks(userId: userId, taskIds: taskIds);
  }
}
