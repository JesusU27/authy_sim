import 'dart:typed_data';
import 'package:authy_sim/features/totp/core/domain/totp_token.dart';
import 'package:crypto/crypto.dart';

class TotpGenerator {
  const TotpGenerator();

  String generate({
    required TotpToken token,
    required int timestampMillis,
  }) {
    final counter = _timeToCounter(
      timestampMillis,
      token.period,
    );

    final hmacBytes = _hmac(
      token.secret,
      counter,
      token.algorithm,
    );

    final codeInt = _dynamicTruncate(hmacBytes);

    final mod = _pow10(token.digits);

    final otp = codeInt % mod;

    return otp.toString().padLeft(token.digits, '0');
  }

  // -------------------------
  // Internals
  // -------------------------

  int _timeToCounter(int millis, int period) {
    final seconds = millis ~/ 1000;
    return seconds ~/ period;
  }

  Uint8List _hmac(
    Uint8List secret,
    int counter,
    TotpAlgorithm algorithm,
  ) {
    final counterBytes = _intToBytes(counter);

    Hmac hmac;

    switch (algorithm) {
      case TotpAlgorithm.sha256:
        hmac = Hmac(sha256, secret);
        break;
      case TotpAlgorithm.sha512:
        hmac = Hmac(sha512, secret);
        break;
      case TotpAlgorithm.sha1:
      
      default:
        hmac = Hmac(sha1, secret);
    }

    final digest = hmac.convert(counterBytes);

    return Uint8List.fromList(digest.bytes);
  }

  int _dynamicTruncate(Uint8List bytes) {
    final offset = bytes.last & 0x0f;

    return ((bytes[offset] & 0x7f) << 24) |
        ((bytes[offset + 1] & 0xff) << 16) |
        ((bytes[offset + 2] & 0xff) << 8) |
        (bytes[offset + 3] & 0xff);
  }

  Uint8List _intToBytes(int value) {
    final bytes = Uint8List(8);

    for (int i = 7; i >= 0; i--) {
      bytes[i] = value & 0xff;
      value >>= 8;
    }

    return bytes;
  }

  int _pow10(int n) {
    var result = 1;
    for (int i = 0; i < n; i++) {
      result *= 10;
    }
    return result;
  }
}
