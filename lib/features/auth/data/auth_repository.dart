
import 'package:authy_sim/core/services/device_service.dart';
import 'package:authy_sim/core/services/session_service.dart';
import 'package:authy_sim/features/auth/domain/models/auth_tokens.dart';

import 'auth_api.dart';

class AuthRepository {
  final AuthApi api;
  final SessionService session;
  final DeviceService device;

  AuthRepository(this.api, this.session, this.device);

  Future<AuthTokens> login(String email, String password) async {

    final deviceId = await device.getDeviceId();

    final data = await api.login(email, password, deviceId);

    await session.saveTokens(
      data['accessToken'],
      data['refreshToken'],
      data['userId'],
      data['typeOfUser'],
    );

    return AuthTokens.fromJson(data);
  }

  Future<AuthTokens> register(String email, String password, String firstName, String lastName, String dateOfBirth, String gender, String phoneNumber) async {
    final deviceId = await device.getDeviceId();
    final data = await api.register(
    email,
    password,
    firstName,
    lastName,
    dateOfBirth,
    gender,
    phoneNumber,
    deviceId,
  );

  await session.saveTokens(
    data['accessToken'],
    data['refreshToken'],
    data['userId'],
    data['typeOfUser'],
  );
  
  return AuthTokens.fromJson(data);
    
}

  Future<void> logout() async {
    try {
      final deviceId = await device.getDeviceId();
      await api.logout(deviceId);
    } finally {
      await session.logout();
    }
  }
}
