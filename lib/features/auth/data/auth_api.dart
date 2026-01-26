import 'package:authy_sim/core/network/api_exception.dart';
import 'package:dio/dio.dart';

class AuthApi {
  final Dio dio;

  AuthApi(this.dio);

  Future<Map<String, dynamic>> login(
    String email,
    String password,
    String deviceId,
  ) async {
    try {
      final response = await dio.post(
        '/auth/login',
        data: {"email": email, "password": password},
        options: Options(headers: {"X-Device-Id": deviceId}),
      );

      return Map<String, dynamic>.from(response.data);

    } on DioException catch (e) {
      final status = e.response?.statusCode ?? 0;
      final data = e.response?.data;

      throw ApiException(
        statusCode: status,
        message: data?['message'] ?? e.message ?? 'Network error',
        data: data,
      );
    }
  }

  Future<Map<String, dynamic>> register(
    String email,
    String password,
    String firstName,
    String lastName,
    String birthday,
    String gender,
    String phoneNumber,
    String deviceId,
  ) async {
    try {
      final response = await dio.post(
        '/auth/register',
        data: {
          "email": email,
          "password": password,
          "firstName": firstName,
          "lastName": lastName,
          "dateOfBirth": birthday,
          "gender": gender,
          "phoneNumber": phoneNumber,
        },
        options: Options(headers: {"X-Device-Id": deviceId}),
      );

      return Map<String, dynamic>.from(response.data);
    } on DioException catch (e) {
      final status = e.response?.statusCode ?? 0;
      final data = e.response?.data;

      throw ApiException(
        statusCode: status,
        message: data?['message'] ?? e.message ?? 'Network error',
        data: data,
      );
    }
  }

  Future<void> logout(String deviceId) async {
    await dio.post(
      '/auth/logout',
      options: Options(headers: {"X-Device-Id": deviceId}),
    );
  }

  Future<Map<String, dynamic>> refresh(
    String refreshToken,
    String deviceId,
  ) async {
    final response = await dio.post(
      '/auth/refresh',
      data: {"refreshToken": refreshToken},
      options: Options(headers: {"X-Device-Id": deviceId}),
    );

    return response.data;
  }
}
