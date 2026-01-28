// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_projects_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProjectsResponseDTO _$GetProjectsResponseDTOFromJson(
        Map<String, dynamic> json) =>
    GetProjectsResponseDTO(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$GetProjectsResponseDTOToJson(
        GetProjectsResponseDTO instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'createdAt': instance.createdAt,
    };
