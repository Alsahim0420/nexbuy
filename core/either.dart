/// Implementación propia de Either para manejo funcional de errores
/// Reemplaza a dartz que está deprecado
///
/// Either representa un valor que puede ser de dos tipos:
/// - Left: Representa un error o caso de fallo
/// - Right: Representa un éxito o caso exitoso
abstract class Either<L, R> {
  const Either();

  /// Crea un Either con un valor Left (error)
  factory Either.left(L value) => Left<L, R>(value);

  /// Crea un Either con un valor Right (éxito)
  factory Either.right(R value) => Right<L, R>(value);

  /// Verifica si es un Left
  bool get isLeft;

  /// Verifica si es un Right
  bool get isRight;

  /// Obtiene el valor Left (solo si es Left)
  L? get left;

  /// Obtiene el valor Right (solo si es Right)
  R? get right;

  /// Aplica una función dependiendo del tipo de Either
  /// [onLeft] se ejecuta si es Left
  /// [onRight] se ejecuta si es Right
  T fold<T>(T Function(L) onLeft, T Function(R) onRight);

  /// Mapea el valor Right si existe
  Either<L, T> map<T>(T Function(R) f);

  /// Mapea el valor Left si existe
  Either<T, R> mapLeft<T>(T Function(L) f);
}

/// Representa el caso Left (error/fallo)
class Left<L, R> extends Either<L, R> {
  final L value;

  const Left(this.value);

  @override
  bool get isLeft => true;

  @override
  bool get isRight => false;

  @override
  L? get left => value;

  @override
  R? get right => null;

  @override
  T fold<T>(T Function(L) onLeft, T Function(R) onRight) => onLeft(value);

  @override
  Either<L, T> map<T>(T Function(R) f) => Left<L, T>(value);

  @override
  Either<T, R> mapLeft<T>(T Function(L) f) => Left<T, R>(f(value));
}

/// Representa el caso Right (éxito)
class Right<L, R> extends Either<L, R> {
  final R value;

  const Right(this.value);

  @override
  bool get isLeft => false;

  @override
  bool get isRight => true;

  @override
  L? get left => null;

  @override
  R? get right => value;

  @override
  T fold<T>(T Function(L) onLeft, T Function(R) onRight) => onRight(value);

  @override
  Either<L, T> map<T>(T Function(R) f) => Right<L, T>(f(value));

  @override
  Either<T, R> mapLeft<T>(T Function(L) f) => Right<T, R>(value);
}
