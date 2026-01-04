import 'package:flutter/material.dart';
import 'package:flutter_states_app/models/user.dart';
import 'package:flutter_states_app/services/user_service.dart';

class Page1Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Page 1')),
      body: StreamBuilder(
        stream: userService.userStreamController,
        builder: (context, AsyncSnapshot<User> snapshot) {
          return snapshot.hasData
              ? InfoUser(user: userService.user)
              : Center(child: Text('Nothing'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.accessibility_new),
        onPressed: () {
          Navigator.pushNamed(context, 'page2');
        },
      ),
    );
  }
}

class InfoUser extends StatelessWidget {
  const InfoUser({super.key, this.user});

  final User? user;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'General',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),
          ListTile(title: Text('Name: ${user?.name}')),
          ListTile(title: Text('Age: ${user?.age}')),

          Text(
            'Jobs',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),
          ListTile(title: Text('Job 1')),
          ListTile(title: Text('Job 2')),
          ListTile(title: Text('Job 3')),
        ],
      ),
    );
  }
}
