part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthSignUp extends AuthEvent {
  final String name;
  final String password;
  final String email;
  AuthSignUp({required this.name, required this.password, required this.email});
}

final class AuthLogIn extends AuthEvent {
  final String email;
  final String password;

  AuthLogIn({required this.email, required this.password});
}

final class AuthIsUserLoggedIn extends AuthEvent {}
