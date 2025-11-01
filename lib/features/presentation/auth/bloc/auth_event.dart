part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthStarted extends AuthEvent {}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
  AuthLoginRequested(this.email, this.password);
}

class AuthRegisterRequested extends AuthEvent {
  final String email;
  final String password;
  AuthRegisterRequested(this.email, this.password);
}

class AuthLoggedIn extends AuthEvent {
  final User user;
  AuthLoggedIn(this.user);
}

class AuthLoggedOut extends AuthEvent {}

class AuthLogoutRequested extends AuthEvent {}
