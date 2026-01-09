import 'package:roomzy/core/config/typedef/typedef.dart';
import 'package:roomzy/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  FutureEither<UserEntity> signup({
    required String email,
    required String password,
    required String firstName,
    required String lastname,
  });

  FutureEither<UserEntity> login({
    required String email,
    required String password,
  });

  FutureEither<UserEntity> getUser();

  FutureEither<void> logout();
}
