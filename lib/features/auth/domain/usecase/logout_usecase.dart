import 'package:roomzy/core/config/typedef/typedef.dart';
import 'package:roomzy/core/usecases/usecase.dart';
import 'package:roomzy/features/auth/domain/repository/auth_repository.dart';

class LogoutUsecase extends UsecaseWithoutParam<void> {
  final AuthRepository authRepository;

  LogoutUsecase(this.authRepository);

  @override
  FutureEither<void> call() {
    return authRepository.logout();
  }
}
