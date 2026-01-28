import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/either.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import '../models/user_model.dart';
import 'api_error.dart';

/// Servicio para consumir la API Fake Store
/// Utiliza Either para manejo de errores funcional
class FakeStoreService {
  static const String baseUrl = 'https://fakestoreapi.com';

  final http.Client client;

  FakeStoreService({http.Client? client}) : client = client ?? http.Client();

  /// Obtiene todos los productos de la API
  /// Retorna `Either<ApiError, List<ProductModel>>`
  Future<Either<ApiError, List<ProductModel>>> getProducts() async {
    try {
      final uri = Uri.parse('$baseUrl/products');
      final response = await client.get(uri).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw const NetworkError('Timeout al obtener productos');
        },
      );

      if (response.statusCode == 200) {
        try {
          final List<dynamic> jsonList = json.decode(response.body);
          final products = jsonList
              .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
              .toList();
          return Either.right(products);
        } catch (e) {
          return Either.left(ParsingError('Error al parsear productos: $e'));
        }
      } else {
        return Either.left(ServerError(
          'Error al obtener productos',
          statusCode: response.statusCode,
        ));
      }
    } on http.ClientException catch (e) {
      return Either.left(NetworkError('Error de conexión: ${e.message}'));
    } on NetworkError catch (e) {
      return Either.left(e);
    } catch (e) {
      return Either.left(UnknownError('Error desconocido: $e'));
    }
  }

  /// Obtiene todas las categorías de la API
  /// Retorna `Either<ApiError, List<CategoryModel>>`
  Future<Either<ApiError, List<CategoryModel>>> getCategories() async {
    try {
      final uri = Uri.parse('$baseUrl/products/categories');
      final response = await client.get(uri).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw const NetworkError('Timeout al obtener categorías');
        },
      );

      if (response.statusCode == 200) {
        try {
          final List<dynamic> jsonList = json.decode(response.body);
          final categories = jsonList
              .map((category) => CategoryModel.fromString(category as String))
              .toList();
          return Either.right(categories);
        } catch (e) {
          return Either.left(ParsingError('Error al parsear categorías: $e'));
        }
      } else {
        return Either.left(ServerError(
          'Error al obtener categorías',
          statusCode: response.statusCode,
        ));
      }
    } on http.ClientException catch (e) {
      return Either.left(NetworkError('Error de conexión: ${e.message}'));
    } on NetworkError catch (e) {
      return Either.left(e);
    } catch (e) {
      return Either.left(UnknownError('Error desconocido: $e'));
    }
  }

  /// Obtiene todos los usuarios de la API
  /// Retorna `Either<ApiError, List<UserModel>>`
  Future<Either<ApiError, List<UserModel>>> getUsers() async {
    try {
      final uri = Uri.parse('$baseUrl/users');
      final response = await client.get(uri).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw const NetworkError('Timeout al obtener usuarios');
        },
      );

      if (response.statusCode == 200) {
        try {
          final List<dynamic> jsonList = json.decode(response.body);
          final users = jsonList
              .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
              .toList();
          return Either.right(users);
        } catch (e) {
          return Either.left(ParsingError('Error al parsear usuarios: $e'));
        }
      } else {
        return Either.left(ServerError(
          'Error al obtener usuarios',
          statusCode: response.statusCode,
        ));
      }
    } on http.ClientException catch (e) {
      return Either.left(NetworkError('Error de conexión: ${e.message}'));
    } on NetworkError catch (e) {
      return Either.left(e);
    } catch (e) {
      return Either.left(UnknownError('Error desconocido: $e'));
    }
  }
}
