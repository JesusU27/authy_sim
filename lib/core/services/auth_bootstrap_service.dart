import 'package:authy_sim/core/services/session_service.dart';
import 'package:dio/dio.dart';
import 'package:jwt_decode/jwt_decode.dart';

class AuthBootstrapService {
  final SessionService session;
  final Dio dio;

  AuthBootstrapService(this.session, this.dio);

  Future<bool> restoreSession() async {
    final access = await session.getAccessToken();
    final refresh = await session.getRefreshToken();

    if (access == null || refresh == null) {
      return false;
    }

    // Si access aún es válido → listo
    if (!Jwt.isExpired(access)) {
      dio.options.headers["Authorization"] = "Bearer $access";
      return true;
    }

    // Access expiró → usamos refresh
    try {
      final res = await dio.post("/auth/refresh", data: {
        "refreshToken": refresh,
      });

      final newAccess = res.data["accessToken"];
      final newRefresh = res.data["refreshToken"];

      await session.saveTokens(newAccess, newRefresh, "", "");

      dio.options.headers["Authorization"] = "Bearer $newAccess";
      return true;
    } catch (e) {
      await session.logout();
      return false;
    }
  }
}
