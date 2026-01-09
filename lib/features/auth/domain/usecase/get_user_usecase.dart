import 'package:roomzy/core/config/typedef/typedef.dart';
import 'package:roomzy/core/usecases/usecase.dart';
import 'package:roomzy/features/auth/domain/entities/user_entity.dart';
import 'package:roomzy/features/auth/domain/repository/auth_repository.dart';

class GetUserUsecase extends UsecaseWithoutParam<UserEntity> {
  final AuthRepository authRepository;

  GetUserUsecase(this.authRepository);

  @override
  FutureEither<UserEntity> call() {
    return authRepository.getUser();
  }
}
