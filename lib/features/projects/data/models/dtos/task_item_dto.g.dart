// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskItemDTO _$TaskItemDTOFromJson(Map<String, dynamic> json) => TaskItemDTO(
      title: json['title'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$TaskItemDTOToJson(TaskItemDTO instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'status': instance.status,
    };
