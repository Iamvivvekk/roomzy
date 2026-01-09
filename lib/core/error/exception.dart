class NetworkException implements Exception {
  final String message;

  NetworkException(this.message);
}

class ServerException implements Exception {
  final String message;
  final String? messageCode;
  ServerException({required this.message, this.messageCode});
}
