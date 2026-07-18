import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_flutter_bloc/event/create_user_event.dart';
import 'package:learn_flutter_bloc/repository/create_user_repo.dart';
import 'package:learn_flutter_bloc/state/create_user_state.dart';

class CreateUserBloc extends Bloc<CreateUserEvent, CreateUserState> {
  final CreateUserRepo createUserRepo;
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  CreateUserBloc({required this.createUserRepo})
    : super(CreateUserInitialState()) {
    on<SubmitCreateUserEvent>((event, emit) async {
      emit(CreateUserSubmittingState());
      try {
        final newUser = await createUserRepo.createUser(
          name: event.name,
          email: event.email,
        );
        emit(CreateUserSuccess(user: newUser));
      } catch (e) {
        emit(CreateUserError(errorData: e.toString()));
      }
    });
  }

  @override
  Future<void> close() {
    // TODO: implement close
    nameController.dispose();
    emailController.dispose();
    return super.close();
  }
}
