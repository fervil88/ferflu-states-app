import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_states_app/bloc/user/user_cubit.dart';
import 'package:flutter_states_app/models/user.dart';

class Page2Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userCubit = context.read<UserCubit>();

    return Scaffold(
      appBar: AppBar(title: Text('Page 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () {
                final user = User(name: 'Fer', age: 60, jobs: []);
                userCubit.selectUser(user);
              },
              color: Colors.blue,
              child: const Text(
                'Set users',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userCubit.setAge(30);
              },
              color: Colors.blue,
              child: const Text(
                'Change age',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userCubit.addJobs();
              },
              color: Colors.blue,
              child: const Text(
                'Add job',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
