import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

class DeviceService {
  static const _storage = FlutterSecureStorage();
  static const _deviceIdKey = 'device_id';

  final _uuid = const Uuid();

  /// Obtiene el deviceId o lo crea si no existe
  Future<String> getDeviceId() async {
    String? deviceId = await _storage.read(key: _deviceIdKey);

    if (deviceId == null) {
      deviceId = _uuid.v4();
      await _storage.write(key: _deviceIdKey, value: deviceId);
    }

    return deviceId;
  }

  /// Elimina el deviceId (solo para debug / reset)
  Future<void> clear() async {
    await _storage.delete(key: _deviceIdKey);
  }
}
