import '../entities/project.dart';
import '../repositories/project_repository.dart';

class GetProjectsUseCase {
  const GetProjectsUseCase(this.repository);

  final ProjectRepository repository;

  Future<List<Project>> call(String userId) {
    return repository.getProjects(userId);
  }
}
