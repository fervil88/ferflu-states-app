// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'user_cubit.dart';

@immutable
abstract class UserState {}

class UserInitial extends UserState {
  final isUserExist = false;

  @override
  String toString() {
    return 'User Initial: isUserExist: $isUserExist';
  }
}

class UserActive extends UserState {
  final isUserExist = true;
  final User user;
  UserActive({required this.user});
}
