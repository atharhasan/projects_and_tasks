import 'package:json_annotation/json_annotation.dart';

part 'create_project_request_dto.g.dart';

@JsonSerializable()
class CreateProjectRequestDTO {
  CreateProjectRequestDTO({
    required this.name,
    required this.description,
  });

  final String name;
  final String description;

  Map<String, dynamic> toJson() => _$CreateProjectRequestDTOToJson(this);
  factory CreateProjectRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$CreateProjectRequestDTOFromJson(json);
}
