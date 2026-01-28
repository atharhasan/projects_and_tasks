import '../models/dtos/create_project_request_dto.dart';
import '../models/dtos/create_project_response_dto.dart';
import '../models/dtos/create_project_with_tasks_request_dto.dart';
import '../models/dtos/create_project_with_tasks_response_dto.dart';
import '../models/dtos/get_projects_response_dto.dart';
import '../models/dtos/task_item_dto.dart';
import 'project_api_client.dart';

class ProjectRemoteDataSource {
  const ProjectRemoteDataSource({required this.projectApiClient});

  final ProjectApiClient projectApiClient;

  Future<List<GetProjectsResponseDTO>> getProjects() async {
    return await projectApiClient.getProjects();
  }

  Future<CreateProjectResponseDTO> createProject({
    required String name,
    required String description,
  }) async {
    return await projectApiClient.createProject(
      CreateProjectRequestDTO(name: name, description: description),
    );
  }

  Future<CreateProjectWithTasksResponseDTO> createProjectWithTasks({
    required String name,
    required String description,
    required List<Map<String, dynamic>> tasks,
  }) async {
    final taskList = tasks
        .map((task) => TaskItemDTO(
              title: task['title'] ?? '',
              description: task['description'] ?? '',
              status: task['status'] ?? 'open',
            ))
        .toList();
    return await projectApiClient.createProjectWithTasks(
      CreateProjectWithTasksRequestDTO(
        name: name,
        description: description,
        tasks: taskList,
      ),
    );
  }
}
