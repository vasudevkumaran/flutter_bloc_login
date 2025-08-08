// lib/features/auth/login/bloc/login_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/login_repository.dart';
import '../../bloc/auth_bloc.dart';
import '../../bloc/auth_event.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository loginRepository;
  final AuthBloc authBloc;

  LoginBloc(this.loginRepository, this.authBloc) : super(LoginInitial()){
    on<LoginButtonPressed>(_onLoginButtonPressed);
  }

  

  void _onLoginButtonPressed(LoginButtonPressed event, Emitter<LoginState> emit) async {
    emit(LoginLoading());
    try {
      final result = await loginRepository.attemptLogin(event.email, event.password);
      if (result['success']) {
        // Tell the global AuthBloc that login was successful
        authBloc.add(LoggedIn());
        emit(LoginSuccess());
      } else {
        emit(LoginFailure(error: result['error']));
      }
    } catch (error) {
      emit(LoginFailure(error: 'Failed to login. Please try again.'));
    }
  }
}