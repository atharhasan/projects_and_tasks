// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_project_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateProjectRequestDTO _$CreateProjectRequestDTOFromJson(
        Map<String, dynamic> json) =>
    CreateProjectRequestDTO(
      name: json['name'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$CreateProjectRequestDTOToJson(
        CreateProjectRequestDTO instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
    };
