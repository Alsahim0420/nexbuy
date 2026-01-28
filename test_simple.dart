import 'services/fake_store_service.dart';
import 'utils/logger.dart';

/// Script de prueba simple para verificar que el proyecto funciona
void main() async {
  print('=' * 80);
  print('PRUEBA SIMPLE DEL PROYECTO DART');
  print('=' * 80);
  print('');

  // Test 1: Verificar que Logger funciona
  print('✅ Test 1: Logger funciona');
  Logger.info('Este es un mensaje de información');
  Logger.success('Este es un mensaje de éxito');
  print('');

  // Test 2: Verificar que el servicio se crea
  print('✅ Test 2: Creando servicio...');
  final service = FakeStoreService();
  print('Servicio creado exitosamente');
  print('');

  // Test 3: Intentar obtener productos (puede tardar)
  print('✅ Test 3: Intentando obtener productos de la API...');
  print('(Esto puede tardar unos segundos...)');
  print('');

  try {
    final result = await service.getProducts();
    
    result.fold(
      // Error
      (error) {
        print('❌ Error al obtener productos:');
        print('   Tipo: ${error.runtimeType}');
        print('   Mensaje: ${error.toString()}');
      },
      // Éxito
      (products) {
        print('✅ ¡Éxito! Se obtuvieron ${products.length} productos');
        if (products.isNotEmpty) {
          print('');
          print('Primer producto:');
          print('  - ID: ${products[0].id}');
          print('  - Título: ${products[0].title}');
          print('  - Precio: \$${products[0].price}');
        }
      },
    );
  } catch (e) {
    print('❌ Excepción: $e');
  }

  print('');
  print('=' * 80);
  print('PRUEBA COMPLETADA');
  print('=' * 80);
}
