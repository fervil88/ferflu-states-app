import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_states_app/models/user.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(UserInitialState()) {
    on<ActivateUserEvent>((event, emit) => emit(UserSetState(event.user)));
    on<ChangeUserAgeEvent>((event, emit) {
      if (state.isUserExist) {
        final userNewAge = state.user!.copyWith(age: event.age);
        emit(UserSetState(userNewAge));
      }
    });

    on<AddUserJobEvent>((event, emit) {
      if (state.isUserExist) {
        final jobs = [
          ...state.user!.jobs,
          "${event.job} ${state.user!.jobs.length}",
        ];
        final userNewAge = state.user!.copyWith(jobs: jobs);
        emit(UserSetState(userNewAge));
      }
    });

    on<DeleteUserEvent>((event, emit) {
      emit(UserInitialState());
    });
  }
}
