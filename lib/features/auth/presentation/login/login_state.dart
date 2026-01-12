
class LoginState {
  final bool isLoading;
  final bool success;
  final String? error;

  const LoginState({
    this.isLoading = false,
    this.success = false,
    this.error,
  });

  factory LoginState.initial() => const LoginState();

  LoginState copyWith({
    bool? isLoading,
    bool? success,
    String? error,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      success: success ?? this.success,
      error: error,
    );
  }
}
