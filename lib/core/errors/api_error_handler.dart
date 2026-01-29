import 'package:dio/dio.dart';

class ApiErrorHandler {
  static String handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'Connection timeout. Please try again.';
        case DioExceptionType.badResponse:
          return _handleResponseError(error.response);
        case DioExceptionType.cancel:
          return 'Request cancelled';
        case DioExceptionType.connectionError:
          return 'No internet connection';
        case DioExceptionType.badCertificate:
          return 'Certificate verification failed';
        case DioExceptionType.unknown:
          return 'An unexpected error occurred';
      }
    }
    return error.toString();
  }

  static String _handleResponseError(Response? response) {
    if (response == null) {
      return 'Unknown error occurred';
    }

    switch (response.statusCode) {
      case 400:
        return _extractErrorMessage(response) ?? 'Bad request';
      case 401:
        return 'Invalid username or password. Please login again.';
      case 403:
        return 'You don\'t have permission.';
      case 404:
        return 'Resource not found';
      case 500:
        return 'Server error. Please try again later.';
      default:
        return _extractErrorMessage(response) ?? 'Error occurred';
    }
  }

  static String? _extractErrorMessage(Response response) {
    try {
      if (response.data is Map) {
        final data = response.data as Map;
        return data['message'] ?? data['error'] ?? data['msg'];
      }
    } catch (e) {
      return null;
    }
    return null;
  }
}
