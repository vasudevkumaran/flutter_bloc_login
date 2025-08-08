// lib/features/auth/bloc/auth_state.dart
import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object> get props => [];
}

// Initial state, while checking for a token
class AuthInitial extends AuthState {}

// User is logged in
class AuthAuthenticated extends AuthState {}

// User is not logged in
class AuthUnauthenticated extends AuthState {}