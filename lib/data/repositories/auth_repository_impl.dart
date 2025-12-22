import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../core/error/failures.dart';
import '../datasources/auth_local_data_source.dart';
import '../models/user_model.dart';
import 'package:dartz/dartz.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;

  // Usuarios locales predefinidos para simulación
  static final Map<String, Map<String, String>> _localUsers = {
    'usuario@nexbuy.com': {
      'password': '123456',
      'name': 'Usuario Demo',
      'id': '1',
    },
    'admin@nexbuy.com': {
      'password': 'admin123',
      'name': 'Administrador',
      'id': '2',
    },
    'cliente@nexbuy.com': {
      'password': 'cliente123',
      'name': 'Cliente Test',
      'id': '3',
    },
  };

  AuthRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      // Simulación de delay de red
      await Future.delayed(const Duration(milliseconds: 500));

      // Validación básica
      if (email.isEmpty || password.isEmpty) {
        return Left(ValidationFailure('Email y contraseña son requeridos'));
      }

      // Buscar usuario en la lista local
      final normalizedEmail = email.toLowerCase().trim();
      final userData = _localUsers[normalizedEmail];

      if (userData == null) {
        return Left(ValidationFailure('Usuario no encontrado'));
      }

      // Verificar contraseña
      if (userData['password'] != password) {
        return Left(ValidationFailure('Contraseña incorrecta'));
      }

      // Login exitoso - crear usuario
      final user = UserModel(
        id: userData['id']!,
        email: normalizedEmail,
        name: userData['name']!,
        createdAt: DateTime.now(),
      );

      await localDataSource.cacheUser(user);
      return Right(user);
    } catch (e) {
      return Left(ServerFailure('Error al iniciar sesión: $e'));
    }
  }

  @override
  Future<Either<Failure, User>> register(String name, String email, String password) async {
    try {
      // Simulación de delay de red
      await Future.delayed(const Duration(milliseconds: 500));

      // Validación básica
      if (name.isEmpty || email.isEmpty || password.isEmpty) {
        return Left(ValidationFailure('Todos los campos son requeridos'));
      }

      if (password.length < 6) {
        return Left(ValidationFailure('La contraseña debe tener al menos 6 caracteres'));
      }

      final normalizedEmail = email.toLowerCase().trim();

      // Verificar si el usuario ya existe
      if (_localUsers.containsKey(normalizedEmail)) {
        return Left(ValidationFailure('El email ya está registrado'));
      }

      // Agregar nuevo usuario a la lista local
      final newId = (_localUsers.length + 1).toString();
      _localUsers[normalizedEmail] = {
        'password': password,
        'name': name,
        'id': newId,
      };

      // Crear usuario
      final user = UserModel(
        id: newId,
        email: normalizedEmail,
        name: name,
        createdAt: DateTime.now(),
      );

      await localDataSource.cacheUser(user);
      return Right(user);
    } catch (e) {
      return Left(ServerFailure('Error al registrar usuario: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.clearCache();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Error al cerrar sesión: $e'));
    }
  }

  @override
  Future<Either<Failure, User?>> getCurrentUser() async {
    try {
      final user = await localDataSource.getCachedUser();
      return Right(user);
    } catch (e) {
      return Left(ServerFailure('Error al obtener usuario: $e'));
    }
  }
}

