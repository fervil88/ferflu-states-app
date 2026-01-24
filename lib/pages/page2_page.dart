import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_states_app/bloc/user/user_bloc.dart';
import 'package:flutter_states_app/models/user.dart';

class Page2Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userBloc = BlocProvider.of<UserBloc>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Page 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () {
                final newUser = User(
                  name: 'Fer',
                  age: 37,
                  jobs: ['full stask'],
                );
                userBloc.add(ActivateUserEvent(newUser));
              },
              color: Colors.blue,
              child: const Text(
                'Set users',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userBloc.add(ChangeUserAgeEvent(60));
              },
              color: Colors.blue,
              child: const Text(
                'Change age',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userBloc.add(AddUserJobEvent("Job"));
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
