import 'package:json_annotation/json_annotation.dart';

part 'register_response_dto.g.dart';

@JsonSerializable()
class RegisterResponseDTO {
  RegisterResponseDTO({
    required this.token,
    required this.name,
    required this.email,
    required this.message,
  });

  final String token;
  final String name;
  final String email;
  final String message;

  Map<String, dynamic> toJson() => _$RegisterResponseDTOToJson(this);
  factory RegisterResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseDTOFromJson(json);
}
