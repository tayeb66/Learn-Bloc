import 'package:learn_flutter_bloc/data_model/user_model.dart';

abstract class UserState {}

class UserInitialData extends UserState{}
class UserLoadingData extends UserState{}

class UserSuccessData extends UserState{
  final List<UserModel> userList;

  UserSuccessData({required this.userList});
}

class UserErrorData extends UserState{
  final String errorData;

  UserErrorData({required this.errorData});
}