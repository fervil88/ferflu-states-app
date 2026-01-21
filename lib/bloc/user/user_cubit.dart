import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_states_app/models/user.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  void selectUser(User user) {
    emit(UserActive(user: user));
  }

  void setAge(int age) {
    final currentState = state;
    if (currentState is UserActive) {
      final newUser = currentState.user.copyWith(age: 30);
      emit(UserActive(user: newUser));
    }
  }

  void addJobs() {
    final currentState = state;
    if (currentState is UserActive) {
      final currentJobList = [
        ...currentState.user.jobs,
        'Job ${currentState.user.jobs.length + 1}',
      ];
      final newUser = currentState.user.copyWith(jobs: currentJobList);
      emit(UserActive(user: newUser));
    }
  }

  void deleteUser() {
    emit(UserInitial());
  }
}
