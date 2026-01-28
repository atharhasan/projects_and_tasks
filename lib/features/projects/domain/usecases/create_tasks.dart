import '../entities/task.dart';
import '../repositories/task_repository.dart';

class CreateTasksUseCase {
  const CreateTasksUseCase(this.repository);

  final TaskRepository repository;

  Future<List<Task>> call({
    required String projectId,
    required List<Map<String, String>> tasks,
  }) {
    return repository.createTasks(projectId: projectId, tasks: tasks);
  }
}
