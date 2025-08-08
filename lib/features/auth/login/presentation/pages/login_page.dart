// lib/features/auth/login/presentation/pages/login_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/auth_bloc.dart';
import '../../bloc/login_bloc.dart';
import '../../bloc/login_event.dart';
import '../../bloc/login_state.dart';
import '../../data/login_repository.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController(text: 'test@test.com');
  final TextEditingController _passwordController = TextEditingController(text: 'password');

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: BlocProvider(
        create: (context) => LoginBloc(
          LoginRepository(),BlocProvider.of<AuthBloc>(context)
        ),
        child: BlocListener<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is LoginFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error), backgroundColor: Colors.red),
              );
            }
          },
          child: BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email')),
                    TextField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
                    const SizedBox(height: 20),
                    if (state is LoginLoading)
                      const CircularProgressIndicator()
                    else
                      ElevatedButton(
                        onPressed: () {
                          final loginBloc = BlocProvider.of<LoginBloc>(context);
                          loginBloc.add(LoginButtonPressed(
                            email: _emailController.text,
                            password: _passwordController.text,
                          ));
                        },
                        child: const Text('Login'),
                      ),
                    // You would navigate to your Forgot Password page from here
                    TextButton(onPressed: () { /* Navigate to Forgot Password */ }, child: Text('Forgot Password?'))
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}