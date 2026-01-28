import 'package:_8com_project/core/api_helper/api_result.dart';
import 'package:_8com_project/core/errors/api_error_handler.dart';

import '../../domain/entities/project.dart';
import '../../domain/repositories/project_repository.dart';
import '../datasources/project_remote_data_source.dart';
import '../mappers/project_mapper.dart';
import '../models/dtos/create_project_response_dto.dart';
import '../models/dtos/create_project_with_tasks_response_dto.dart';
import '../models/dtos/get_projects_response_dto.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  const ProjectRepositoryImpl({required this.projectRemoteDataSource});

  final ProjectRemoteDataSource projectRemoteDataSource;

  @override
  Future<List<Project>> getProjects(String userId) async {
    try {
      List<GetProjectsResponseDTO> projectsDTO =
          await projectRemoteDataSource.getProjects();

      // Mapping the response model to entities
      List<Project> projects =
          ProjectMapper.fromGetProjectsResponseDTOList(projectsDTO);

      return projects;
    } catch (error) {
      throw ApiErrorHandler.handle(error);
    }
  }

  @override
  Future<ApiResult<Project>> createProject({
    required String name,
    required String description,
  }) async {
    try {
      CreateProjectResponseDTO createProjectResponseDTO =
          await projectRemoteDataSource.createProject(
        name: name,
        description: description,
      );

      // Mapping the response model to entity
      Project project =
          ProjectMapper.fromCreateProjectResponseDTO(createProjectResponseDTO);

      return ApiResult.success(project);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<Project>> createProjectWithTasks({
    required String name,
    required String description,
    required List<Map<String, dynamic>> tasks,
  }) async {
    try {
      CreateProjectWithTasksResponseDTO response =
          await projectRemoteDataSource.createProjectWithTasks(
        name: name,
        description: description,
        tasks: tasks,
      );

      // Mapping the response model to entity
      Project project =
          ProjectMapper.fromCreateProjectWithTasksResponseDTO(response);

      return ApiResult.success(project);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
