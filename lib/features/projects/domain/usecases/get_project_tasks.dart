import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetProjectTasksUseCase {
  const GetProjectTasksUseCase(this.repository);

  final TaskRepository repository;

  Future<List<Task>> call(String projectId) {
    return repository.getProjectTasks(projectId);
  }
}
