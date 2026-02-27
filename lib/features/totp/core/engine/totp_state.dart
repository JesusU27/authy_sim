class TotpState {
  final String code;
  final int remaining;
  final double progress;

  const TotpState({
    required this.code,
    required this.remaining,
    required this.progress,
  });

  factory TotpState.initial() => const TotpState(
        code: "------",
        remaining: 30,
        progress: 1,
      );

  TotpState copyWith({
    String? code,
    int? remaining,
    double? progress,
  }) {
    return TotpState(
      code: code ?? this.code,
      remaining: remaining ?? this.remaining,
      progress: progress ?? this.progress,
    );
  }
}
