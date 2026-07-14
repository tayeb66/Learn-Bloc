import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_flutter_bloc/bloc/user_details_bloc.dart';
import 'package:learn_flutter_bloc/state/user_details_state.dart';
import 'package:learn_flutter_bloc/widgets/widgets.dart';

class UserDetailsView extends StatelessWidget {
  const UserDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Details Page"),
      body: Center(
        child: BlocBuilder<UserDetailsBloc,UserDetailsState>(
          builder: (context, state) {
            if(state is UserDetailsLoading || state is UserDetailsInitial){
              return const CircularProgressIndicator();
            }
            else if(state is UserDetailsSuccess){
              final userData = state.userDetailsData;
              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.account_box, size: 80, color: Colors.blue),
                        const SizedBox(height: 12),
                        Text(userData.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text("Email: ${userData.email}", style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 6),
                        Text("User System ID: ${userData.id}", style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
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
