import '../../../../core/api_helper/api_result.dart';
import '../entities/project.dart';
import '../repositories/project_repository.dart';

class CreateProjectUseCase {
  const CreateProjectUseCase(this.repository);

  final ProjectRepository repository;

  Future<ApiResult<Project>> call({
    required String name,
    required String description,
  }) {
    return repository.createProject(name: name, description: description);
  }
}
