import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_flutter_bloc/data_model/user_details_model.dart';
import 'package:learn_flutter_bloc/event/user_details_event.dart';
import 'package:learn_flutter_bloc/repository/user_details_repo.dart';
import 'package:learn_flutter_bloc/state/user_details_state.dart';

class UserDetailsBloc extends Bloc<UserDetailsEvent,UserDetailsState>{
  final UserDetailsRepo userDetailsRepo;
  UserDetailsBloc({required this.userDetailsRepo}) : super(UserDetailsInitial()){
    on<LoadUserDetailsEvent>((event, emit) async{
      emit(UserDetailsLoading());

      try{
        UserDetailsModel userDetails = await userDetailsRepo.fetchUserDetails(id: event.id);
        emit(UserDetailsSuccess(userDetailsData: userDetails));
      }catch (e){
        emit(UserDetailsError(errorData: e.toString()));
      }
    });
  }
}