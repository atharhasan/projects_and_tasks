import '../../domain/entities/project.dart';
import '../models/dtos/create_project_response_dto.dart';
import '../models/dtos/create_project_with_tasks_response_dto.dart';
import '../models/dtos/get_projects_response_dto.dart';

class ProjectMapper {
  /// Convert CreateProjectResponseDTO to Project entity
  static Project fromCreateProjectResponseDTO(CreateProjectResponseDTO dto) {
    return Project(
      id: dto.id.toString(),
      name: dto.name,
      description: dto.description,
      createdAt: DateTime.parse(dto.createdAt),
    );
  }

  /// Convert GetProjectsResponseDTO to Project entity
  static Project fromGetProjectsResponseDTO(GetProjectsResponseDTO dto) {
    return Project(
      id: dto.id.toString(),
      name: dto.name,
      description: dto.description,
      createdAt: DateTime.parse(dto.createdAt),
    );
  }

  /// Convert CreateProjectWithTasksResponseDTO to Project entity
  static Project fromCreateProjectWithTasksResponseDTO(
      CreateProjectWithTasksResponseDTO dto) {
    return Project(
      id: dto.projectId.toString(),
      name: dto.projectName,
      description: dto.projectDescription,
      createdAt: DateTime.parse(dto.projectCreatedAt),
    );
  }

  /// Convert list of GetProjectsResponseDTO to Project entities
  static List<Project> fromGetProjectsResponseDTOList(
      List<GetProjectsResponseDTO> dtoList) {
    return dtoList.map((dto) => fromGetProjectsResponseDTO(dto)).toList();
  }
}
