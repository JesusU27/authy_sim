import 'package:authy_sim/core/network/auth_interceptor.dart';
import 'package:authy_sim/core/network/base_url_provider.dart';
import 'package:authy_sim/core/services/device_provider.dart';
import 'package:authy_sim/core/services/session_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



final dioProvider = Provider<Dio>((ref) {
  final session = ref.read(sessionServiceProvider);
  final deviceService = ref.read(deviceServiceProvider);
  final baseUrl = ref.read(baseUrlProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {"Content-Type": "application/json"},
    ),
  );

  dio.interceptors.add(AuthInterceptor(session, deviceService, dio));
  return dio;
});
