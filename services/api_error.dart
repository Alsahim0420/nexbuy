/// Clase base para errores de la API
abstract class ApiError {
  final String message;

  const ApiError(this.message);

  @override
  String toString() => message;
}

/// Error de red (conexión, timeout, etc.)
class NetworkError extends ApiError {
  const NetworkError(super.message);
}

/// Error del servidor (4xx, 5xx)
class ServerError extends ApiError {
  final int? statusCode;

  const ServerError(super.message, {this.statusCode});

  @override
  String toString() => statusCode != null 
      ? 'ServerError($statusCode): $message' 
      : 'ServerError: $message';
}

/// Error de parsing (JSON inválido, estructura incorrecta)
class ParsingError extends ApiError {
  const ParsingError(super.message);
}

/// Error desconocido
class UnknownError extends ApiError {
  const UnknownError(super.message);
}
