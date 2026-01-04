// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter_states_app/models/user.dart';

class _UserService {
  User? _user;
  final StreamController<User> _userStreamController =
      StreamController.broadcast();
  _UserService();

  User? get user => _user;

  bool get userExist => user != null;

  Stream<User> get userStreamController => _userStreamController.stream;

  void setUser(User user) {
    _user = user;
    _userStreamController.add(user);
  }

  void updateAge(int newAge) {
    _user?.age = newAge;
  }

  dispose() {
    _userStreamController.close();
  }
}

final userService = _UserService();
