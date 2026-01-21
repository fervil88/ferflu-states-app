// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_states_app/models/user.dart';

class UserService with ChangeNotifier {
  User? _user;
  User? get user => _user;
  bool isUserExist() => _user != null;

  set user(User? newUser) {
    _user = newUser;
    notifyListeners();
  }

  void setAge(int newAge) {
    _user?.age = newAge;
    notifyListeners();
  }

  void removeUser() {
    _user = null;
    notifyListeners();
  }

  void addJobs() {
    String newJob = 'Nothing';
    if (_user != null) {
      newJob = 'Job: ${_user!.jobs.length + 1}';
    }
    _user?.jobs.add(newJob);
    notifyListeners();
  }
}
