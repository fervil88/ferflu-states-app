part of 'user_bloc.dart';

@immutable
abstract class UserEvent {}

class ActivateUserEvent extends UserEvent {
  final User user;
  ActivateUserEvent(this.user);
}

class ChangeUserAgeEvent extends UserEvent {
  final int age;
  ChangeUserAgeEvent(this.age);
}

class AddUserJobEvent extends UserEvent {
  final String job;
  AddUserJobEvent(this.job);
}

class DeleteUserEvent extends UserEvent {
  DeleteUserEvent();
}
