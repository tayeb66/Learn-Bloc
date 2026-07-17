abstract class CreateUserEvent {}

class SubmitCreateUserEvent extends CreateUserEvent {
  final String name;
  final String email;

  SubmitCreateUserEvent({required this.name, required this.email});
}
