import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/api_helper/api_constants.dart';
import '../models/dtos/assign_user_to_tasks_request_dto.dart';
import '../models/dtos/assign_user_to_tasks_response_dto.dart';
import '../models/dtos/change_task_status_request_dto.dart';
import '../models/dtos/create_project_request_dto.dart';
import '../models/dtos/create_project_response_dto.dart';
import '../models/dtos/create_project_with_tasks_request_dto.dart';
import '../models/dtos/create_project_with_tasks_response_dto.dart';
import '../models/dtos/create_tasks_request_dto.dart';
import '../models/dtos/get_projects_response_dto.dart';
import '../models/dtos/task_response_dto.dart';

part 'project_api_client.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ProjectApiClient {
  factory ProjectApiClient(Dio dio, {String baseUrl}) = _ProjectApiClient;

  @GET(ApiConstants.getProjects)
  Future<List<GetProjectsResponseDTO>> getProjects();

  @POST(ApiConstants.createProject)
  Future<CreateProjectResponseDTO> createProject(
      @Body() CreateProjectRequestDTO request);

  @POST(ApiConstants.createProjectWithTask)
  Future<CreateProjectWithTasksResponseDTO> createProjectWithTasks(
      @Body() CreateProjectWithTasksRequestDTO request);

  @POST(ApiConstants.createTaskForProject)
  Future<List<TaskResponseDTO>> createTasks(
    @Path('projectId') String projectId,
    @Body() CreateTasksRequestDTO request,
  );

  @GET(ApiConstants.getProjectTasks)
  Future<List<TaskResponseDTO>> getProjectTasks(
    @Path('projectId') String projectId,
  );

  @PUT(ApiConstants.assignUserToTask)
  Future<List<AssignUserToTasksResponseDTO>> assignUserToTasks(
    @Body() AssignUserToTasksRequestDTO request,
  );

  @PUT(ApiConstants.changeTaskStatus)
  Future<TaskResponseDTO> changeTaskStatus(
    @Path('taskId') int taskId,
    @Body() ChangeTaskStatusRequestDTO request,
  );
}
