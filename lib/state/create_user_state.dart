class LoginState {
  final bool rememberMe;
  final bool enableBiometrics;
  final String genderSelection;
  final bool isSubmitting;
  final String? errorMessage;

  LoginState({
    this.rememberMe = false,
    this.enableBiometrics = false,
    this.genderSelection = 'Male',
    this.isSubmitting = false,
    this.errorMessage,
  });

  LoginState copyWith({
    bool? rememberMe,
    bool? enableBiometrics,
    String? genderSelection,
    bool? isSubmitting,
    String? errorMessage,
  }) {
    return LoginState(
      rememberMe: rememberMe ?? this.rememberMe,
      enableBiometrics: enableBiometrics ?? this.enableBiometrics,
      genderSelection: genderSelection ?? this.genderSelection,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
