import 'package:json_annotation/json_annotation.dart';

part 'get_projects_response_dto.g.dart';

@JsonSerializable()
class GetProjectsResponseDTO {
  GetProjectsResponseDTO({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
  });

  final int id;
  final String name;
  final String description;
  final String createdAt;

  Map<String, dynamic> toJson() => _$GetProjectsResponseDTOToJson(this);
  factory GetProjectsResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$GetProjectsResponseDTOFromJson(json);
}
