import 'package:equatable/equatable.dart';
import 'package:roomzy/core/config/typedef/typedef.dart';
import 'package:roomzy/core/usecases/usecase.dart';
import 'package:roomzy/features/auth/domain/entities/user_entity.dart';
import 'package:roomzy/features/auth/domain/repository/auth_repository.dart';

class LoginUsecase extends Usecase<UserEntity, LoginParams> {
  final AuthRepository authRepository;
  

  LoginUsecase(this.authRepository);

  @override
  FutureEither<UserEntity> call(LoginParams login) {
    return authRepository.login(email: login.email, password: login.password);
  }
}

class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams(this.email, this.password);

  @override
  List<Object?> get props => [email, password];
}
