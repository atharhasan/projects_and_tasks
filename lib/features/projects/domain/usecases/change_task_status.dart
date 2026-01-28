import '../entities/task.dart';
import '../repositories/task_repository.dart';

class ChangeTaskStatusUseCase {
  const ChangeTaskStatusUseCase(this.repository);

  final TaskRepository repository;

  Future<Task> call({
    required int taskId,
    required String status,
  }) {
    return repository.changeTaskStatus(taskId: taskId, status: status);
  }
}
