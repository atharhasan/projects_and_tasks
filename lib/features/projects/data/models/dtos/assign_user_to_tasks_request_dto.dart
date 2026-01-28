import 'package:json_annotation/json_annotation.dart';

part 'assign_user_to_tasks_request_dto.g.dart';

@JsonSerializable()
class AssignUserToTasksRequestDTO {
  const AssignUserToTasksRequestDTO({
    required this.userId,
    required this.taskIds,
  });

  final int userId;
  final List<int> taskIds;

  factory AssignUserToTasksRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$AssignUserToTasksRequestDTOFromJson(json);

  Map<String, dynamic> toJson() => _$AssignUserToTasksRequestDTOToJson(this);
}
