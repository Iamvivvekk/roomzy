import 'package:equatable/equatable.dart';
import 'package:roomzy/core/config/typedef/typedef.dart';
import 'package:roomzy/core/usecases/usecase.dart';
import 'package:roomzy/features/auth/domain/entities/user_entity.dart';
import 'package:roomzy/features/auth/domain/repository/auth_repository.dart';

class SignupUsecase extends Usecase<UserEntity, SignupParams> {
  final AuthRepository authRepository;

  SignupUsecase(this.authRepository);

  @override
  FutureEither<UserEntity> call(SignupParams signup) {
    return authRepository.signup(
      email: signup.email,
      firstName: signup.firstName,
      lastname: signup.lastName,
      password: signup.password,
    );
  }
}

class SignupParams extends Equatable {
  final String email;
  final String password;
  final String firstName;
  final String lastName;

  const SignupParams({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
  });

  @override
  List<Object?> get props => [email, password, firstName, lastName];
}
