import '../data_model/user_model.dart';

abstract class CreateUserState {}

class CreateUserInitialState extends CreateUserState {}

class CreateUserSubmittingState extends CreateUserState {}

class CreateUserSuccess extends CreateUserState {
  final UserModel user;

  CreateUserSuccess({required this.user});
}

class CreateUserError extends CreateUserState {
  final String errorData;

  CreateUserError({required this.errorData});
}
