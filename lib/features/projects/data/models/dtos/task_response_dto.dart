import 'package:json_annotation/json_annotation.dart';

part 'task_response_dto.g.dart';

@JsonSerializable()
class TaskResponseDTO {
  TaskResponseDTO({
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

  Map<String, dynamic> toJson() => _$TaskResponseDTOToJson(this);
  factory TaskResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$TaskResponseDTOFromJson(json);
}
