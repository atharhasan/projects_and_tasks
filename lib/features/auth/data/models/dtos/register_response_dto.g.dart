// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterResponseDTO _$RegisterResponseDTOFromJson(Map<String, dynamic> json) =>
    RegisterResponseDTO(
      token: json['token'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$RegisterResponseDTOToJson(
        RegisterResponseDTO instance) =>
    <String, dynamic>{
      'token': instance.token,
      'name': instance.name,
      'email': instance.email,
      'message': instance.message,
    };
