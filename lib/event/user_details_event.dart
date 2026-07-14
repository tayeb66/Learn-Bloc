abstract class UserDetailsEvent {}

class LoadUserDetailsEvent extends UserDetailsEvent{
  final int id;

  LoadUserDetailsEvent({required this.id});
}