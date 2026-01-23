import 'services/fake_store_service.dart';
import 'utils/logger.dart';

/// Script principal para consumir la API Fake Store
/// Demuestra el uso de Either para manejo de errores funcional
void main() async {
  Logger.section('Iniciando consumo de API Fake Store');
  
  final service = FakeStoreService();

  // Consumir endpoint 1: Productos
  await _fetchAndDisplayProducts(service);

  // Consumir endpoint 2: Categorías
  await _fetchAndDisplayCategories(service);

  // Consumir endpoint 3: Usuarios
  await _fetchAndDisplayUsers(service);
  
  Logger.success('Proceso completado exitosamente');
}

/// Obtiene y muestra los productos en consola
Future<void> _fetchAndDisplayProducts(FakeStoreService service) async {
  Logger.info('Solicitando productos de la API...');
  final result = await service.getProducts();

  result.fold(
    // Manejo del error (Left)
    (error) {
      Logger.error(
        'Error al obtener productos',
        error: error,
        context: {
          'tipo': error.runtimeType.toString(),
          'mensaje': error.message,
        },
      );
    },
    // Manejo del éxito (Right)
    (products) {
      Logger.success('Productos obtenidos exitosamente: ${products.length}');
      Logger.section('Productos (mostrando primeros 5)');
      
      for (var i = 0; i < products.length && i < 5; i++) {
        final product = products[i];
        Logger.data(
          'Producto ${i + 1}: ${product.title}',
          {
            'ID': product.id,
            'Precio': '\$${product.price.toStringAsFixed(2)}',
            'Categoría': product.category,
            'Descripción': _truncateText(product.description, 80),
            'Rating': '${product.rating.rate} ⭐ (${product.rating.count} reseñas)',
            'Imagen': product.image,
          },
        );
      }

      if (products.length > 5) {
        Logger.info('... y ${products.length - 5} productos más disponibles');
      }
    },
  );
}

/// Obtiene y muestra las categorías en consola
Future<void> _fetchAndDisplayCategories(FakeStoreService service) async {
  Logger.info('Solicitando categorías de la API...');
  final result = await service.getCategories();

  result.fold(
    // Manejo del error (Left)
    (error) {
      Logger.error(
        'Error al obtener categorías',
        error: error,
        context: {
          'tipo': error.runtimeType.toString(),
          'mensaje': error.message,
        },
      );
    },
    // Manejo del éxito (Right)
    (categories) {
      Logger.success('Categorías obtenidas exitosamente: ${categories.length}');
      final categoryNames = categories.map((c) => c.name).toList();
      Logger.list('Categorías disponibles', categoryNames);
    },
  );
}

/// Obtiene y muestra los usuarios en consola
Future<void> _fetchAndDisplayUsers(FakeStoreService service) async {
  Logger.info('Solicitando usuarios de la API...');
  final result = await service.getUsers();

  result.fold(
    // Manejo del error (Left)
    (error) {
      Logger.error(
        'Error al obtener usuarios',
        error: error,
        context: {
          'tipo': error.runtimeType.toString(),
          'mensaje': error.message,
        },
      );
    },
    // Manejo del éxito (Right)
    (users) {
      Logger.success('Usuarios obtenidos exitosamente: ${users.length}');
      Logger.section('Usuarios (mostrando primeros 3)');
      
      for (var i = 0; i < users.length && i < 3; i++) {
        final user = users[i];
        Logger.data(
          'Usuario ${i + 1}: ${user.name.firstname} ${user.name.lastname}',
          {
            'ID': user.id,
            'Username': user.username,
            'Email': user.email,
            'Teléfono': user.phone,
            'Dirección': '${user.address.street} #${user.address.number}, ${user.address.city}',
            'Código Postal': user.address.zipcode,
            'Geolocalización': '(${user.address.geolocation.lat}, ${user.address.geolocation.long})',
          },
        );
      }

      if (users.length > 3) {
        Logger.info('... y ${users.length - 3} usuarios más disponibles');
      }
    },
  );
}

/// Trunca un texto a una longitud máxima
String _truncateText(String text, int maxLength) {
  if (text.length <= maxLength) {
    return text;
  }
  return '${text.substring(0, maxLength)}...';
}
