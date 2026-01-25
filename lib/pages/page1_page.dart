import 'package:flutter/material.dart';
import 'package:flutter_states_app/controllers/user_controller.dart';
import 'package:flutter_states_app/models/user.dart';
import 'package:flutter_states_app/pages/page2_page.dart';
import 'package:get/get.dart';

class Page1Page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userController = Get.put(UserController());
    return Scaffold(
      appBar: AppBar(title: Text('Page 1')),
      body: Obx(
        () =>
            userController.isUserExist.value
                ? InfoWidget(user: userController.user.value)
                : Center(child: Text('No user')),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.accessibility_new),
        //onPressed: () => Navigator.pushNamed(context, 'page2'),
        onPressed: () => Get.to(Page2Page()),
      ),
    );
  }
}

class InfoWidget extends StatelessWidget {
  final User user;
  const InfoWidget({super.key, required this.user});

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
          ListTile(title: Text('Name: ${user.name}')),
          ListTile(title: Text('Age: ${user.age}')),

          Text(
            'Jobs',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Divider(),
          ...user.jobs!.map((job) => ListTile(title: Text(job))),
        ],
      ),
    );
  }
}
