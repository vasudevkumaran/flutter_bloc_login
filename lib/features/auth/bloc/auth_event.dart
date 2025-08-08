import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object> get props => [];
}

// Event to check auth status when the app starts
class AppStarted extends AuthEvent {}

// Event when user successfully logs in
class LoggedIn extends AuthEvent {}

// Event when user logs out
class LoggedOut extends AuthEvent {}