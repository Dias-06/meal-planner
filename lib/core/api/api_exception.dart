sealed class ApiException implements Exception {}

class NetworkException extends ApiException {}

class ServerException extends ApiException {
  ServerException({required this.statusCode});
  final int statusCode;
}
