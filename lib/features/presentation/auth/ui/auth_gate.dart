import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_page.dart';
import '../bloc/auth_bloc.dart';
import '../../home/ui/home_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthLoading || state is AuthInitial) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (state is AuthUnauthenticated) {
          return const LoginPage();
        }
        if (state is AuthAuthenticated) {
          return const HomePage();
        }
        return const SizedBox.shrink();
      },
    );
  }
}
