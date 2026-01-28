import 'package:json_annotation/json_annotation.dart';

part 'create_project_response_dto.g.dart';

@JsonSerializable()
class CreateProjectResponseDTO {
  CreateProjectResponseDTO({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
  });

  final int id;
  final String name;
  final String description;
  final String createdAt;

  Map<String, dynamic> toJson() => _$CreateProjectResponseDTOToJson(this);
  factory CreateProjectResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$CreateProjectResponseDTOFromJson(json);
}
