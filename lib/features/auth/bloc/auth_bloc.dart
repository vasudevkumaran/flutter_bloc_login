// lib/features/auth/bloc/auth_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AppStarted>(_onAppStarted);
    on<LoggedIn>(_onLoggedIn);
    on<LoggedOut>(_onLoggedOut);
  }

  void _onAppStarted(AppStarted event, Emitter<AuthState> emit) {
    // Here you would check for a saved token (e.g., in SharedPreferences)
    // For this example, we'll start as unauthenticated.
    emit(AuthUnauthenticated());
  }

  void _onLoggedIn(LoggedIn event, Emitter<AuthState> emit) {
    // In a real app, you would save the token here.
    emit(AuthAuthenticated());
  }

  void _onLoggedOut(LoggedOut event, Emitter<AuthState> emit) {
    // In a real app, you would delete the token here.
    emit(AuthUnauthenticated());
  }
}