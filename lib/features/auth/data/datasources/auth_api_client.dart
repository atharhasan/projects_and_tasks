import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/api_helper/api_constants.dart';
import '../models/dtos/login_request_dto.dart';
import '../models/dtos/login_response_dto.dart';
import '../models/dtos/register_request_dto.dart';
import '../models/dtos/register_response_dto.dart';

part 'auth_api_client.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class AuthApiClient {
  factory AuthApiClient(Dio dio, {String baseUrl}) = _AuthApiClient;

  @POST(ApiConstants.register)
  Future<RegisterResponseDTO> register(@Body() RegisterRequestDTO request);

  @POST(ApiConstants.login)
  Future<LoginResponseDTO> login(@Body() LoginRequestDTO request);
}
