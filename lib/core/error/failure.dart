// ignore_for_file: overridden_fields

import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  final String message;

  const Failure({this.message = ""});

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  @override
  final String message;

  const ServerFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class NetworkFailure extends Failure {
  @override
  final String message;

  const NetworkFailure(this.message);

  @override
  List<Object?> get props => [message];
}
