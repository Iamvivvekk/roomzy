part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthUnAuthenticated extends AuthState {}

final class AuthFailure extends AuthState {
  final Failure failure;
  const AuthFailure(this.failure);

  @override
  List<Object> get props => [failure];
}

final class AuthAuthenticated extends AuthState {
  final UserEntity user;
  const AuthAuthenticated(this.user);

  @override
  List<Object> get props => [user];
}
