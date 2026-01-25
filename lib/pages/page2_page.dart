import 'package:flutter/material.dart';
import 'package:flutter_states_app/controllers/user_controller.dart';
import 'package:flutter_states_app/models/user.dart';
import 'package:get/get.dart';

class Page2Page extends StatelessWidget {
  final userController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Page 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () {
                User newUser = User(name: 'Fer', age: 37, jobs: ['Full stack']);
                userController.setUser(newUser);
                Get.snackbar("User set", '');
              },
              color: Colors.blue,
              child: const Text(
                'Set users',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userController.changeAge(1000);
                Get.snackbar("Age changed", '');
              },
              color: Colors.blue,
              child: const Text(
                'Change age',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userController.addJob('Job #${userController.jobsCount + 1}');
                Get.snackbar("Job added", '');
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
