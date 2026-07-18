abstract class LoginEvent{}

class ToggleRememberMeEvent extends LoginEvent{
  final bool value;

  ToggleRememberMeEvent({required this.value});
}

class ToggleBiometricsEvent extends LoginEvent{
  final bool value;

  ToggleBiometricsEvent({required this.value});
}

class ChangeGenderEvent extends LoginEvent {
  final String gender;
  ChangeGenderEvent(this.gender);
}

class SubmitLoginEvent extends LoginEvent {
  final String email;
  final String password;
  SubmitLoginEvent({required this.email, required this.password});
}