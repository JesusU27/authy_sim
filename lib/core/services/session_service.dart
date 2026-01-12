import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decode/jwt_decode.dart';

class SessionService {
  static const _storage = FlutterSecureStorage();

  Future<void> saveTokens(
    String accessToken,
    String refreshToken,
    String userId,
    String typeOfUser,
  ) async {
    await _storage.write(key: 'accessToken', value: accessToken);
    await _storage.write(key: 'refreshToken', value: refreshToken);
    await _storage.write(key: 'userId', value: userId);
    await _storage.write(key: 'typeOfUser', value: typeOfUser);
  }

  Future<String?> getAccessToken() async {
    return await _storage.read(key: 'accessToken');
  }

  Future<String?> getRefreshToken() async {
    return await _storage.read(key: 'refreshToken');
  }

  Future<void> logout() async {
    await _storage.deleteAll();
  }

  Future<void> clearTokens() async {
    await _storage.delete(key: 'accessToken');
    await _storage.delete(key: 'refreshToken');
  }

  Future<String?> getUserId() {
    return _storage.read(key: 'userId');
  }

  Future<String?> getUserType() => _storage.read(key: 'typeOfUser');


  Future<bool> hasSession() async {
    final refresh = await getRefreshToken();
    return refresh != null;
  }

  Future<bool> isLogged() async {
    final token = await getAccessToken();
    if (token == null) return false;
    return !Jwt.isExpired(token);
  }
}
