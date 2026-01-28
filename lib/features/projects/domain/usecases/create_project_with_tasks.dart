import '../../../../core/api_helper/api_result.dart';
import '../entities/project.dart';
import '../repositories/project_repository.dart';

class CreateProjectWithTasksUseCase {
  const CreateProjectWithTasksUseCase(this.repository);

  final ProjectRepository repository;

  Future<ApiResult<Project>> call({
    required String name,
    required String description,
    required List<Map<String, dynamic>> tasks,
  }) {
    return repository.createProjectWithTasks(
      name: name,
      description: description,
      tasks: tasks,
    );
  }
}
