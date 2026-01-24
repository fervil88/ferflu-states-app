part of 'user_bloc.dart';

@immutable
abstract class UserState {
  final bool isUserExist;
  final User? user;

  const UserState({this.isUserExist = false, this.user});
}

class UserInitialState extends UserState {
  const UserInitialState() : super(isUserExist: false, user: null);
}

class UserSetState extends UserState {
  final User newUser;
  const UserSetState(this.newUser) : super(isUserExist: true, user: newUser);
}
