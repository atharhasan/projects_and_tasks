// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskResponseDTO _$TaskResponseDTOFromJson(Map<String, dynamic> json) =>
    TaskResponseDTO(
      id: (json['id'] as num).toInt(),
      projectId: (json['projectId'] as num).toInt(),
      projectName: json['projectName'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      assignedUserId: (json['assignedUserId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TaskResponseDTOToJson(TaskResponseDTO instance) =>
    <String, dynamic>{
      'id': instance.id,
      'projectId': instance.projectId,
      'projectName': instance.projectName,
      'title': instance.title,
      'description': instance.description,
      'status': instance.status,
      'assignedUserId': instance.assignedUserId,
    };
