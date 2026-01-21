import 'package:flutter/material.dart';
import 'package:flutter_states_app/models/user.dart';
import 'package:flutter_states_app/services/user_service.dart';
import 'package:provider/provider.dart';

class Page2Page extends StatelessWidget {
  const Page2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final userService = Provider.of<UserService>(context);

    return Scaffold(
      appBar: AppBar(title: Text(userService.user?.name ?? 'Page 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () {
                final jobs = ['Designer', 'Developer', 'Engineer AI prompt'];
                userService.user = User(name: 'Fer', age: 37, jobs: jobs);
              },
              color: Colors.blue,
              child: const Text(
                'Set users',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userService.setAge(30);
              },
              color: Colors.blue,
              child: const Text(
                'Change age',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userService.addJobs();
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
