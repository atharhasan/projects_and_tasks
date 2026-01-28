import 'package:json_annotation/json_annotation.dart';

part 'assign_user_to_tasks_response_dto.g.dart';

@JsonSerializable()
class AssignUserToTasksResponseDTO {
  const AssignUserToTasksResponseDTO({
    required this.id,
    required this.projectId,
    required this.projectName,
    required this.title,
    required this.description,
    required this.status,
    this.assignedUserId,
  });

  final int id;
  final int projectId;
  final String projectName;
  final String title;
  final String description;
  final String status;
  final int? assignedUserId;

  factory AssignUserToTasksResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$AssignUserToTasksResponseDTOFromJson(json);

  Map<String, dynamic> toJson() => _$AssignUserToTasksResponseDTOToJson(this);
}
