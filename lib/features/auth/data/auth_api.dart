import 'package:dio/dio.dart';

class AuthApi {
  final Dio dio;

  AuthApi(this.dio);

  Future<Map<String, dynamic>> login(
    String email,
    String password,
    String deviceId,
  ) async {
    final response = await dio.post(
      '/auth/login',
      data: {"email": email, "password": password},
      options: Options(headers: {"X-Device-Id": deviceId}),
    );

    return response.data;
  }

  Future<Map<String, dynamic>> register(
    String email,
    String password,
    String firstName,
    String lastName,
    String birthday,
    String gender,
    String phoneNumber,
  ) async {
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
    );

    return response.data;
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
