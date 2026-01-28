import 'package:json_annotation/json_annotation.dart';

part 'create_project_with_tasks_response_dto.g.dart';

@JsonSerializable()
class CreateProjectWithTasksResponseDTO {
  CreateProjectWithTasksResponseDTO({
    required this.projectId,
    required this.projectName,
    required this.projectDescription,
    required this.projectCreatedAt,
    required this.tasks,
  });

  final int projectId;
  final String projectName;
  final String projectDescription;
  final String projectCreatedAt;
  final List<TaskDetailDTO> tasks;

  Map<String, dynamic> toJson() =>
      _$CreateProjectWithTasksResponseDTOToJson(this);
  factory CreateProjectWithTasksResponseDTO.fromJson(
          Map<String, dynamic> json) =>
      _$CreateProjectWithTasksResponseDTOFromJson(json);
}

@JsonSerializable()
class TaskDetailDTO {
  TaskDetailDTO({
    required this.id,
    required this.projectId,
    required this.projectName,
    required this.title,
    required this.description,
    required this.status,
  });

  final int id;
  final int projectId;
  final String projectName;
  final String title;
  final String description;
  final String status;

  Map<String, dynamic> toJson() => _$TaskDetailDTOToJson(this);
  factory TaskDetailDTO.fromJson(Map<String, dynamic> json) =>
      _$TaskDetailDTOFromJson(json);
}
