import '../../domain/entities/user.dart';
import '../models/dtos/login_response_dto.dart';
import '../models/dtos/register_response_dto.dart';

class AuthMapper {
  /// Convert RegisterResponseDTO to User entity
  static User fromRegisterResponseDTO(RegisterResponseDTO dto) {
    return User(
      id: dto.name, // Using name as ID since API doesn't return ID
      email: dto.email,
      name: dto.name,
      token: dto.token,
    );
  }

  /// Convert LoginResponseDTO to User entity
  static User fromLoginResponseDTO(LoginResponseDTO dto) {
    return User(
      id: dto.name, // Using name as ID since API doesn't return ID
      email: dto.email,
      name: dto.name,
      token: dto.token,
    );
  }
}
