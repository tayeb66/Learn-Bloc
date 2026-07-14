import 'package:learn_flutter_bloc/data_model/user_details_model.dart';

abstract class UserDetailsState {}

class UserDetailsInitial extends UserDetailsState{}
class UserDetailsLoading extends UserDetailsState{}

class UserDetailsSuccess extends UserDetailsState{
  final UserDetailsModel userDetailsData;

  UserDetailsSuccess({required this.userDetailsData});
}

class UserDetailsError extends UserDetailsState{
  final String errorData;

  UserDetailsError({required this.errorData});
}