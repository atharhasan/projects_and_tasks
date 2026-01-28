// import 'dart:async';

// import '../../../../core/api_helper/api_result.dart';
// import '../../domain/entities/user.dart';
// import '../../domain/repositories/auth_repository.dart';
// import '../models/user_model.dart';

// class InMemoryAuthRepository implements AuthRepository {
//   final Map<String, UserModel> _users = {};

//   @override
//   Future<ApiResult<User>> login(
//       {required String userName, required String password}) async {
//     await Future<void>.delayed(const Duration(milliseconds: 250));
//     final existing = _users[userName.toLowerCase()];
//     if (existing == null || existing.password != password) {
//       return ApiResult.failure('Invalid email or password');
//     }
//     return ApiResult.success(existing);
//   }

//   @override
//   Future<ApiResult<User>> register({
//     required String username,
//     required String email,
//     required String password,
//   }) async {
//     await Future<void>.delayed(const Duration(milliseconds: 250));
//     final key = email.toLowerCase();
//     if (_users.containsKey(key)) {
//       return ApiResult.failure('User already exists');
//     }
//     final user = UserModel(
//       id: DateTime.now().microsecondsSinceEpoch.toString(),
//       email: email,
//       password: password,
//       name: username,
//     );
//     _users[key] = user;
//     return ApiResult.success(user);
//   }
// }
