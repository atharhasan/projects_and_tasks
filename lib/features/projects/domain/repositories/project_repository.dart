import '../../../../core/api_helper/api_result.dart';
import '../entities/project.dart';

abstract class ProjectRepository {
  Future<List<Project>> getProjects(String userId);

  Future<ApiResult<Project>> createProject({
    required String name,
    required String description,
  });

  Future<ApiResult<Project>> createProjectWithTasks({
    required String name,
    required String description,
    required List<Map<String, dynamic>> tasks,
  });
}
