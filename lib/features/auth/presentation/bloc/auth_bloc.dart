import 'dart:async';
import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:roomzy/core/dependency_injection/dependency_injection_config.dart';
import 'package:roomzy/core/error/failure.dart';
import 'package:roomzy/features/auth/domain/entities/user_entity.dart';

import '../../domain/usecase/auth_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUsecase;
  final LogoutUsecase logoutUsecase;
  final GetUserUsecase getUserUsecase;
  final SignupUsecase signupUsecase;

  AuthBloc({
    required this.getUserUsecase,
    required this.loginUsecase,
    required this.logoutUsecase,
    required this.signupUsecase,
  }) : super(AuthInitial()) {
    on<AuthSignupEvent>(_onAuthSignupEvent);

    on<AuthLoginEvent>(_onAuthLoginEvent);

    on<AuthGetUserEvent>(_onAuthGetUserEvent);

    on<AuthLogoutEvent>(_onAuthLogoutEvent);
  }

  FutureOr<void> _onAuthSignupEvent(
    AuthSignupEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final signupResponse = await signupUsecase(
      SignupParams(
        email: event.email,
        password: event.password,
        firstName: event.firstName,
        lastName: event.lastName,
      ),
    );
    signupResponse.fold(
      (failure) {
        switch (failure) {
          case NetworkFailure():
            emit(AuthFailure(failure));

            return;
          case ServerFailure():
            emit(AuthFailure(failure));
            return;
        }
      },
      (user) {
        emit(AuthAuthenticated(user));
      },
    );
  }

  FutureOr<void> _onAuthLoginEvent(
    AuthLoginEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final loginResponse = await loginUsecase(
      LoginParams(event.email, event.password),
    );

    loginResponse.fold(
      (failure) {
        switch (failure) {
          case NetworkFailure():
            emit(AuthFailure(failure));

            return;
          case ServerFailure():
            emit(AuthFailure(failure));
            return;
        }
      },
      (user) {
        emit(AuthAuthenticated(user));
      },
    );
  }

  FutureOr<void> _onAuthGetUserEvent(
    AuthGetUserEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    log("called get user");
    final getUserResponse = await getUserUsecase();
    getUserResponse.fold(
      (failure) {
        switch (failure) {
          case NetworkFailure():
            emit(AuthFailure(failure));

            return;
          case ServerFailure():
            emit(AuthFailure(failure));
            return;
        }
      },
      (user) {
        emit(AuthAuthenticated(user));
        log("user got");
      },
    );
  }

  FutureOr<void> _onAuthLogoutEvent(
    AuthLogoutEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final logourResponse = await logoutUsecase();
    logourResponse.fold(
      (failure) {
        switch (failure) {
          case NetworkFailure():
            emit(AuthFailure(failure));

            return;
          case ServerFailure():
            emit(AuthFailure(failure));
            return;
        }
      },
      (user) async {
        await resetDependencies();
        emit(AuthUnAuthenticated());
      },
    );
  }
}
