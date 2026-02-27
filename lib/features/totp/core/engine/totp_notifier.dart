import 'dart:async';

import 'package:authy_sim/features/totp/core/domain/totp_token.dart';
import 'package:authy_sim/features/totp/core/engine/totp_clock.dart';
import 'package:authy_sim/features/totp/core/engine/totp_generator.dart';
import 'package:authy_sim/features/totp/core/engine/totp_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TotpNotifier extends Notifier<TotpState> {
  late final TotpGenerator _generator;
  late final TotpClock _clock;

  StreamSubscription? _sub;
  TotpToken? _token;

  @override
  TotpState build() {
    _generator = const TotpGenerator();
    _clock = TotpClock(period: 30);

    ref.onDispose(() {
      _sub?.cancel();
    });

    return TotpState.initial();
  }

  void start(TotpToken token) {
    _token = token;

    _sub?.cancel();

    _sub = _clock.start().listen((tick) {
      final code = _generator.generate(
        token: token,
        timestampMillis: tick.timestampMillis,
      );

      final progress = tick.remainingSeconds / token.period;

      state = state.copyWith(
        code: code,
        remaining: tick.remainingSeconds,
        progress: progress,
      );
    });
  }
}
