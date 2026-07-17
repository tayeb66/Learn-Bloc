import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:learn_flutter_bloc/bloc/create_user_bloc.dart';
import 'package:learn_flutter_bloc/bloc/user_bloc.dart';
import 'package:learn_flutter_bloc/bloc/user_details_bloc.dart';
import 'package:learn_flutter_bloc/event/user_event.dart';
import 'package:learn_flutter_bloc/repository/create_user_repo.dart';
import 'package:learn_flutter_bloc/repository/user_details_repo.dart';
import 'package:learn_flutter_bloc/repository/user_repo.dart';
import 'package:learn_flutter_bloc/view/user_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => UserRepo()),
        RepositoryProvider(create: (context) => UserDetailsRepo()),
        RepositoryProvider(create: (context) => CreateUserRepo()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                UserBloc(userRepo: RepositoryProvider.of<UserRepo>(context))
                  ..add(LoadUserEvent()),
          ),
          BlocProvider(
            create: (context) => UserDetailsBloc(
              userDetailsRepo: RepositoryProvider.of<UserDetailsRepo>(context),
            ),
          ),
          BlocProvider(
            create: (context) => CreateUserBloc(
              createUserRepo: RepositoryProvider.of<CreateUserRepo>(context),
            ),
          ),
        ],
        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          home: HomePage(),
        ),
      ),
    );
  }
}
