import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required super.id,
    required super.email,
    required this.password,
    super.name,
    super.token,
  });

  final String password;
}
