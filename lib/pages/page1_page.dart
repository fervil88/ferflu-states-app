import 'package:flutter/material.dart';
import 'package:flutter_states_app/models/user.dart';
import 'package:flutter_states_app/services/user_service.dart';
import 'package:provider/provider.dart';

class Page1Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userService = Provider.of<UserService>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Page 1'),
        actions: [
          IconButton(
            onPressed: () {
              userService.removeUser();
            },
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body:
          userService.isUserExist()
              ? InfoWidget(user: userService.user)
              : Center(child: Text('No user')),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.accessibility_new),
        onPressed: () {
          Navigator.pushNamed(context, 'page2');
        },
      ),
    );
  }
}

class InfoWidget extends StatelessWidget {
  final User? user;
  const InfoWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final jobs = user?.jobs ?? [];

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
          ListTile(title: Text('Age:${user?.age}')),

          Text(
            'Jobs',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),
          ...jobs.map((element) => ListTile(title: Text(element))).toList(),
          //ListTile(title: Text('Job 3')),
        ],
      ),
    );
  }
}
