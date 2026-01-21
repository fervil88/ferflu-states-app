import 'package:flutter/material.dart';
import 'package:flutter_states_app/models/user.dart';
import 'package:flutter_states_app/services/user_service.dart';

class Page2Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StreamBuilder(
          stream: userService.userStreamController,
          builder: (context, AsyncSnapshot<User> snapshot) {
            return snapshot.hasData
                ? Text(snapshot.data?.name ?? 'Page 2')
                : Text('Page 2');
          },
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () {
                final user = User(name: '', age: 20, jobs: []);
                userService.setUser(user);
              },
              color: Colors.blue,
              child: const Text(
                'Set users',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userService.updateAge(30);
              },
              color: Colors.blue,
              child: const Text(
                'Change age',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {},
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
