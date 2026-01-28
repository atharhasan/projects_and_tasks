import 'package:json_annotation/json_annotation.dart';

part 'login_request_dto.g.dart';

@JsonSerializable()
class LoginRequestDTO {
  LoginRequestDTO({
    required this.userName,
    required this.password,
  });

  @JsonKey(name: 'username')
  final String userName;
  final String password;

  Map<String, dynamic> toJson() => _$LoginRequestDTOToJson(this);
  factory LoginRequestDTO.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestDTOFromJson(json);
}
