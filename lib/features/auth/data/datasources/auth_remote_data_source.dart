// import '../../domain/entities/user.dart';
// import '../mappers/auth_mapper.dart';
// import '../models/dtos/login_request_dto.dart';
// import '../models/dtos/register_request_dto.dart';
// import 'auth_api_client.dart';

// abstract class AuthRemoteDataSource {
//   Future<User> register({
//     required String username,
//     required String email,
//     required String password,
//   });

//   Future<User> login({required String email, required String password});
// }

// class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
//   const AuthRemoteDataSourceImpl(this._apiClient);

//   final AuthApiClient _apiClient;

//   @override
//   Future<User> register({
//     required String username,
//     required String email,
//     required String password,
//   }) async {
//     final request = RegisterRequestDTO(
//       username: username,
//       email: email,
//       password: password,
//     );
//     final response = await _apiClient.register(request);
//     return AuthMapper.fromRegisterResponseDTO(response);
//   }

//   @override
//   Future<User> login({required String email, required String password}) async {
//     final request = LoginRequestDTO(email: email, password: password);
//     final response = await _apiClient.login(request);
//     return AuthMapper.fromLoginResponseDTO(response);
//   }
// }
