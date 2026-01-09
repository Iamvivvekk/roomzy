import 'package:flutter/foundation.dart' show debugPrint;
import 'package:fpdart/fpdart.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:roomzy/core/config/typedef/typedef.dart';
import 'package:roomzy/core/error/exception.dart';
import 'package:roomzy/core/error/failure.dart';
import 'package:roomzy/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:roomzy/features/auth/data/models/user_register_model.dart';
import 'package:roomzy/features/auth/domain/entities/user_entity.dart';
import 'package:roomzy/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthRemoteDatasource _remoteDataSource;
  final InternetConnection _internetConnection;

  AuthRepositoryImpl({
    required AuthRemoteDatasource authRemoteDatasource,
    required InternetConnection internetConnection,
  }) : _remoteDataSource = authRemoteDatasource,
       _internetConnection = internetConnection;

  @override
  FutureEither<UserEntity> getUser() async {
    try {
      final bool isConnected = await _internetConnection.hasInternetAccess;
      if (!isConnected) {
        return Left(NetworkFailure("No internet"));
      }
      final user = await _remoteDataSource.getUser();
      return Right(user);
    } on ServerException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      debugPrint(e.toString());
      return Left(ServerFailure("Unexpected error occured"));
    }
  }

  @override
  FutureEither<UserEntity> login({
    required String email,
    required String password,
  }) async {
    try {
      final bool isConnected = await _internetConnection.hasInternetAccess;
      if (!isConnected) {
        return Left(NetworkFailure("No internet"));
      }
      final user = await _remoteDataSource.login(
        email: email,
        password: password,
      );
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      debugPrint(e.toString());
      return Left(ServerFailure("Unexpected error occured"));
    }
  }

  @override
  FutureEither<void> logout() async {
    try {
      final bool isConnected = await _internetConnection.hasInternetAccess;
      if (!isConnected) {
        return Left(NetworkFailure("No internet"));
      }
      await _remoteDataSource.logout();
      return Right(null);
    } on ServerException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      debugPrint(e.toString());
      return Left(ServerFailure("Unexpected error occured"));
    }
  }

  @override
  FutureEither<UserEntity> signup({
    required String email,
    required String password,
    required String firstName,
    required String lastname,
  }) async {
    try {
      final bool isConnected = await _internetConnection.hasInternetAccess;
      if (!isConnected) {
        return Left(NetworkFailure("No internet"));
      }
      final userRegister = UserRegisterModel(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastname,
        phone: "",
        fcmToken: "",
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      final user = await _remoteDataSource.signup(userRegister);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      debugPrint(e.toString());
      return Left(ServerFailure("Unexpected error occured"));
    }
  }
}
