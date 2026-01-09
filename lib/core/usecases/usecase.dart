import 'package:equatable/equatable.dart';
import 'package:roomzy/core/config/typedef/typedef.dart';

abstract class Usecase<T, Param> {
  FutureEither<T> call(Param param);
}

abstract class UsecaseWithoutParam<T> {
  FutureEither<T> call();
}

class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
