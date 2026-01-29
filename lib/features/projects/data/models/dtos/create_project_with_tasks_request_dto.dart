import 'package:json_annotation/json_annotation.dart';
import 'task_item_dto.dart';

part 'create_project_with_tasks_request_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateProjectWithTasksRequestDTO {
  CreateProjectWithTasksRequestDTO({
    required this.name,
    required this.description,
    required this.tasks,
  });

  final String name;
  final String description;
  final List<TaskItemDTO> tasks;

  Map<String, dynamic> toJson() =>
      _$CreateProjectWithTasksRequestDTOToJson(this);
  factory CreateProjectWithTasksRequestDTO.fromJson(
          Map<String, dynamic> json) =>
      _$CreateProjectWithTasksRequestDTOFromJson(json);
}
