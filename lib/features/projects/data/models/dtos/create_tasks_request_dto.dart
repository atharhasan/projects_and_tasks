import 'package:json_annotation/json_annotation.dart';
import 'task_item_dto.dart';

part 'create_tasks_request_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateTasksRequestDTO {
  CreateTasksRequestDTO({
    required this.tasks,
  });

  final List<TaskItemDTO> tasks;

  Map<String, dynamic> toJson() => _$CreateTasksRequestDTOToJson(this);
  factory CreateTasksRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$CreateTasksRequestDTOFromJson(json);
}
