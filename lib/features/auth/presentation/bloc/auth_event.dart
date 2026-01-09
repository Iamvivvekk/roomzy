part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

final class AuthSignupEvent extends AuthEvent {
  final String email;
  final String password;
  final String confirmPassword;
  final String firstName;
  final String lastName;

  const AuthSignupEvent({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.confirmPassword,
  });

  @override
  List<Object> get props => [
    email,
    password,
    firstName,
    lastName,
    confirmPassword,
  ];
}

final class AuthLoginEvent extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginEvent({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

final class AuthGetUserEvent extends AuthEvent {}

final class AuthLogoutEvent extends AuthEvent {}
