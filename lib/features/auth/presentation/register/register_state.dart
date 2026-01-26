class RegisterState {
    final bool isLoading;
    final bool success;
    final String? error;

    const RegisterState({
        this.isLoading = false,
        this.success = false,
        this.error,
    });

    factory RegisterState.initial() => const RegisterState();

    

    RegisterState copyWith({
        bool? isLoading,
        bool? success,
        String? error,
    }) {
        return RegisterState(
            isLoading: isLoading ?? this.isLoading,
            success: success ?? this.success,
            error: error,
        );
    }
}