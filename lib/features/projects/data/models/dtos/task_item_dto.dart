import 'package:json_annotation/json_annotation.dart';

part 'task_item_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class TaskItemDTO {
  TaskItemDTO({
    required this.title,
    required this.description,
    required this.status,
  });

  final String title;
  final String description;
  final String status;

  Map<String, dynamic> toJson() => _$TaskItemDTOToJson(this);
  factory TaskItemDTO.fromJson(Map<String, dynamic> json) =>
      _$TaskItemDTOFromJson(json);
}
