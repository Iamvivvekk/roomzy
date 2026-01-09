import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:roomzy/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:roomzy/features/auth/data/repository/auth_repository_impl.dart';
import 'package:roomzy/features/auth/domain/repository/auth_repository.dart';
import 'package:roomzy/features/auth/domain/usecase/auth_usecase.dart';
import 'package:roomzy/features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

FutureOr<void> resetDependencies() async {
  await sl.reset();
  await initializeDependencies();
}

FutureOr<void> initializeDependencies() async {
  // Datasource

  /// Firebase Auth
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  /// Firebase Firestore
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  /// Internet connection checker plus
  sl.registerLazySingleton(() => InternetConnection());

  /// Authentication Dependencies

  sl.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(auth: sl(), firestore: sl()),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDatasource: sl(),
      internetConnection: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetUserUsecase(sl()));
  sl.registerLazySingleton(() => LoginUsecase(sl()));
  sl.registerLazySingleton(() => SignupUsecase(sl()));
  sl.registerLazySingleton(() => LogoutUsecase(sl()));

  /// Auth Bloc
  sl.registerLazySingleton(
    () => AuthBloc(
      getUserUsecase: sl(),
      loginUsecase: sl(),
      logoutUsecase: sl(),
      signupUsecase: sl(),
    ),
  );
}
