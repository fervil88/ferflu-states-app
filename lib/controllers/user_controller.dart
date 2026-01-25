import 'package:flutter_states_app/models/user.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  var isUserExist = false.obs;
  var user = User().obs;

  int get jobsCount {
    return user.value.jobs?.length ?? 0;
  }

  void setUser(User newUser) {
    isUserExist.value = true;
    user.value = newUser;
  }

  void changeAge(int age) {
    if (isUserExist.value) {
      user.update((user) {
        user!.age = age;
      });
    }
  }

  void addJob(String job) {
    user.update((user) {
      user!.jobs = [...?user.jobs, job];
    });
  }
}
