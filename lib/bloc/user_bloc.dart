import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_flutter_bloc/event/user_event.dart';
import 'package:learn_flutter_bloc/repository/user_repo.dart';
import 'package:learn_flutter_bloc/state/user_state.dart';

class UserBloc extends Bloc<UserEvent,UserState>{
  final UserRepo userRepo;
  UserBloc({required this.userRepo}) : super(UserInitialData()){
    on<LoadUserEvent>((event, emit) async{
      emit(UserLoadingData());
      
      try{
        final userList = await userRepo.fetchUserData();
        emit(UserSuccessData(userList: userList));
      }catch (e){
        emit(UserErrorData(errorData: e.toString().replaceAll("Exception: ", "")));
      }
    });
  }
}