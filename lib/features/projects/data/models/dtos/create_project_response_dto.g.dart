// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_project_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateProjectResponseDTO _$CreateProjectResponseDTOFromJson(
        Map<String, dynamic> json) =>
    CreateProjectResponseDTO(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$CreateProjectResponseDTOToJson(
        CreateProjectResponseDTO instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'createdAt': instance.createdAt,
    };
