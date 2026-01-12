import 'package:authy_sim/core/services/device_service.dart';
import 'package:authy_sim/core/services/session_service.dart';
import 'package:dio/dio.dart';
import 'package:jwt_decode/jwt_decode.dart';

class AuthInterceptor extends Interceptor {
  final SessionService session;
  final DeviceService deviceService;
  final Dio dio;

  bool _isRefreshing = false;
  final List<RequestOptions> _retryQueue = [];

  AuthInterceptor(this.session, this.deviceService, this.dio);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await session.getAccessToken();
    final deviceId = await deviceService.getDeviceId();

    if (token != null && !Jwt.isExpired(token)) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    options.headers['x-device-id'] = deviceId;
    
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      final refreshToken = await session.getRefreshToken();

      if (refreshToken == null) {
        await session.logout();
        return handler.reject(err);
      }

      _retryQueue.add(err.requestOptions);

      if (_isRefreshing) return;

      _isRefreshing = true;

      try {
        
        final deviceId = await deviceService.getDeviceId();

        final response = await dio.post(
          '/auth/refresh',
          data: {'refreshToken': refreshToken},
          options: Options(
            headers: {
              'x-device-id': deviceId,
            },
          ),
        );

        final newAccess = response.data['accessToken'];
        final newRefresh = response.data['refreshToken'];

        await session.saveTokens(
          newAccess,
          newRefresh,
          await session.getUserId() ?? '',
          await session.getUserType() ?? '',
        );

        for (final req in _retryQueue) {
          req.headers['Authorization'] = 'Bearer $newAccess';
          await dio.fetch(req);
        }

        _retryQueue.clear();
      } catch (_) {
        await session.logout();
      } finally {
        _isRefreshing = false;
      }
    }

    handler.next(err);
  }
}
