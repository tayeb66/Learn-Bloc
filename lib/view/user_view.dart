import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:learn_flutter_bloc/bloc/user_bloc.dart';
import 'package:learn_flutter_bloc/bloc/user_details_bloc.dart';
import 'package:learn_flutter_bloc/event/user_details_event.dart';
import 'package:learn_flutter_bloc/event/user_event.dart';
import 'package:learn_flutter_bloc/state/user_state.dart';
import 'package:learn_flutter_bloc/view/user_details_view.dart';
import 'package:learn_flutter_bloc/widgets/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Learn Flutter Bloc"),
      body: Center(
        child: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {
            /*if(state is UserInitialData){
              return ElevatedButton(
                onPressed: () => context.read<UserBloc>().add(LoadUserEvent()),
                child: const Text('Load Live Data'),
              );
            }*/
            if (state is UserLoadingData || state is UserInitialData) {
              return const CircularProgressIndicator();
            } else if (state is UserSuccessData) {
              return ListView.builder(
                itemCount: state.userList.length,
                itemBuilder: (context, index) {
                  final user = state.userList[index];
                  return GestureDetector(
                    onTap: () {
                      context.read<UserDetailsBloc>().add(
                        LoadUserDetailsEvent(id: user.id),
                      );
                      /*Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const UserDetailsView(),
                        ),
                      );*/
                      Get.to(UserDetailsView());
                    },
                    child: ListTile(
                      leading: CircleAvatar(child: Text('${user.id}')),
                      title: Text(
                        user.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(user.email),
                    ),
                  );
                },
              );
            } else if (state is UserErrorData) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.errorData,
                      style: const TextStyle(color: Colors.red),
                      textAlign: .center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<UserBloc>().add(LoadUserEvent()),
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
