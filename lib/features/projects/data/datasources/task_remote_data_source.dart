import '../models/dtos/assign_user_to_tasks_request_dto.dart';
import '../models/dtos/assign_user_to_tasks_response_dto.dart';
import '../models/dtos/change_task_status_request_dto.dart';
import '../models/dtos/create_tasks_request_dto.dart';
import '../models/dtos/task_item_dto.dart';
import '../models/dtos/task_response_dto.dart';
import 'project_api_client.dart';

class TaskRemoteDataSource {
  const TaskRemoteDataSource({required this.projectApiClient});

  final ProjectApiClient projectApiClient;

  Future<List<TaskResponseDTO>> createTasks({
    required String projectId,
    required List<TaskItemDTO> tasks,
  }) async {
    return await projectApiClient.createTasks(
      projectId,
      CreateTasksRequestDTO(tasks: tasks),
    );
  }

  Future<List<TaskResponseDTO>> getProjectTasks(String projectId) async {
    return await projectApiClient.getProjectTasks(projectId);
  }

  Future<List<AssignUserToTasksResponseDTO>> assignUserToTasks({
    required int userId,
    required List<int> taskIds,
  }) async {
    return await projectApiClient.assignUserToTasks(
      AssignUserToTasksRequestDTO(userId: userId, taskIds: taskIds),
    );
  }

  Future<TaskResponseDTO> changeTaskStatus({
    required int taskId,
    required String status,
  }) async {
    return await projectApiClient.changeTaskStatus(
      taskId,
      ChangeTaskStatusRequestDTO(status: status),
    );
  }
}
