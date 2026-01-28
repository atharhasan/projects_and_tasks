import 'package:json_annotation/json_annotation.dart';

part 'login_response_dto.g.dart';

@JsonSerializable()
class LoginResponseDTO {
  LoginResponseDTO({
    required this.token,
    required this.name,
    required this.email,
    required this.message,
  });

  final String token;
  final String name;
  final String email;
  final String message;

  Map<String, dynamic> toJson() => _$LoginResponseDTOToJson(this);
  factory LoginResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDTOFromJson(json);
}
