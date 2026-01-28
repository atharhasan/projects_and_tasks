import 'package:json_annotation/json_annotation.dart';

part 'change_task_status_request_dto.g.dart';

@JsonSerializable()
class ChangeTaskStatusRequestDTO {
  const ChangeTaskStatusRequestDTO({
    required this.status,
  });

  final String status;

  factory ChangeTaskStatusRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$ChangeTaskStatusRequestDTOFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeTaskStatusRequestDTOToJson(this);
}
