import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_flutter_bloc/event/create_user_event.dart';
import 'package:learn_flutter_bloc/repository/create_user_repo.dart';
import 'package:learn_flutter_bloc/state/create_user_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final CreateUserRepo createUserRepo;
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  LoginBloc({required this.createUserRepo})
    : super(LoginState()) {
    on<ToggleRememberMeEvent>((event, emit) {
      emit(state.copyWith(rememberMe: event.value));
    });

    on<ToggleBiometricsEvent>((event, emit) {
      emit(state.copyWith(enableBiometrics: event.value));
    });

    on<ChangeGenderEvent>((event, emit) {
      emit(state.copyWith(genderSelection: event.gender));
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
