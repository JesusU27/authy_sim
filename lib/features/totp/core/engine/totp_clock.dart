import 'dart:async';

class TotpTick {
  final int timestampMillis;
  final int remainingSeconds;

  const TotpTick({
    required this.timestampMillis,
    required this.remainingSeconds,
  });
}

class TotpClock {
  final int period;

  TotpClock({
    this.period = 30,
  });

  Stream<TotpTick> start() {
    late Timer timer;
    final controller = StreamController<TotpTick>();

    void emit() {
      final now = DateTime.now().millisecondsSinceEpoch;

      final seconds = now ~/ 1000;
      final remaining = period - (seconds % period);

      controller.add(
        TotpTick(
          timestampMillis: now,
          remainingSeconds: remaining,
        ),
      );
    }

    // emitir inmediato
    emit();

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => emit(),
    );

    controller.onCancel = () {
      timer.cancel();
    };

    return controller.stream;
  }
}
