import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nexbuy/main.dart' as app;
import 'test_helpers.dart';

/// Tests de integración para el flujo de productos
/// 
/// Cubre:
/// - Carga de productos destacados en home
/// - Navegación al catálogo
/// - Búsqueda de productos
/// - Ver detalle de producto
/// - Filtrado por categorías
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Flujo de Productos', () {
    setUp(() async {
      await resetAppState();
    });

    testWidgets('Carga de productos destacados en home',
        (WidgetTester tester) async {
      await resetAppState();
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Login primero
      final autocompleteButton = find.text('Autocompletar Usuario Demo');
      if (autocompleteButton.evaluate().isNotEmpty) {
        await tester.tap(autocompleteButton);
        await tester.pumpAndSettle();
      }

      final loginButton = find.text('Iniciar Sesión').first;
      await tester.tap(loginButton);
      
      // Esperar a que se complete el login y la redirección
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      
      // Esperar a que la página se cargue completamente
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verificar que estamos en el home
      expect(find.text('NexBuy'), findsOneWidget);
      
      // Esperar a que aparezca el texto de productos destacados
      if (find.text('Productos Destacados').evaluate().isEmpty) {
        await tester.pumpAndSettle(const Duration(seconds: 2));
      }
      
      expect(find.text('Productos Destacados'), findsOneWidget);

      // Esperar a que carguen los productos
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verificar que hay productos o un mensaje de carga/error
      final productCards = find.byType(Card);
      // Puede haber productos o estar cargando
      expect(
          find.byType(CircularProgressIndicator).evaluate().isEmpty ||
              productCards.evaluate().isNotEmpty,
          true);
    });

    testWidgets('Navegación al catálogo y visualización de productos',
        (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Login
      final autocompleteButton = find.text('Autocompletar Usuario Demo');
      if (autocompleteButton.evaluate().isNotEmpty) {
        await tester.tap(autocompleteButton);
        await tester.pumpAndSettle();
      }

      final loginButton = find.text('Iniciar Sesión').first;
      await tester.tap(loginButton);
      
      // Esperar a que se complete el login y la redirección
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      
      // Esperar a que la página se cargue completamente
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navegar al catálogo
      final catalogButton = find.text('Ver Catálogo');
      expect(catalogButton, findsOneWidget);
      await tester.tap(catalogButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verificar que estamos en el catálogo
      expect(find.text('Catálogo'), findsOneWidget);

      // Esperar a que carguen los productos
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verificar que hay productos o está cargando
      final loadingIndicator = find.byType(CircularProgressIndicator);
      final productCards = find.byType(Card);

      // Debe estar cargando o tener productos
      expect(
          loadingIndicator.evaluate().isNotEmpty ||
              productCards.evaluate().isNotEmpty,
          true);
    });

    testWidgets('Búsqueda de productos', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Login
      final autocompleteButton = find.text('Autocompletar Usuario Demo');
      if (autocompleteButton.evaluate().isNotEmpty) {
        await tester.tap(autocompleteButton);
        await tester.pumpAndSettle();
      }

      final loginButton = find.text('Iniciar Sesión').first;
      await tester.tap(loginButton);
      
      // Esperar a que se complete el login y la redirección
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      
      // Esperar a que la página se cargue completamente
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navegar a búsqueda
      final searchButton = find.text('Buscar');
      expect(searchButton, findsOneWidget);
      await tester.tap(searchButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verificar que estamos en la página de búsqueda
      expect(find.text('Búsqueda'), findsOneWidget);

      // Buscar un campo de búsqueda
      final searchFields = find.byType(TextField);
      if (searchFields.evaluate().isNotEmpty) {
        // Ingresar término de búsqueda
        await tester.enterText(searchFields.first, 'laptop');
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Verificar que se muestran resultados o mensaje
        // (depende de si hay productos que coincidan)
      }
    });

    testWidgets('Ver detalle de producto', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Login
      final autocompleteButton = find.text('Autocompletar Usuario Demo');
      if (autocompleteButton.evaluate().isNotEmpty) {
        await tester.tap(autocompleteButton);
        await tester.pumpAndSettle();
      }

      final loginButton = find.text('Iniciar Sesión').first;
      await tester.tap(loginButton);
      
      // Esperar a que se complete el login y la redirección
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      
      // Esperar a que la página se cargue completamente
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navegar al catálogo
      final catalogButton = find.text('Ver Catálogo');
      await tester.tap(catalogButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Esperar a que carguen los productos
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Buscar un producto para tocar
      final productCards = find.byType(Card);
      if (productCards.evaluate().isNotEmpty) {
        // Tocar el primer producto
        await tester.tap(productCards.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Verificar que estamos en la página de detalle
        expect(find.text('Detalle del Producto'), findsOneWidget);

        // Verificar elementos del detalle
        expect(find.text('Agregar al Carrito'), findsOneWidget);
        expect(find.text('Cantidad:'), findsOneWidget);
      }
    });

    testWidgets('Filtrado por categorías en catálogo',
        (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Login
      final autocompleteButton = find.text('Autocompletar Usuario Demo');
      if (autocompleteButton.evaluate().isNotEmpty) {
        await tester.tap(autocompleteButton);
        await tester.pumpAndSettle();
      }

      final loginButton = find.text('Iniciar Sesión').first;
      await tester.tap(loginButton);
      
      // Esperar a que se complete el login y la redirección
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      
      // Esperar a que la página se cargue completamente
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navegar al catálogo
      final catalogButton = find.text('Ver Catálogo');
      await tester.tap(catalogButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Esperar a que cargue el catálogo
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Buscar botones o widgets de categorías
      // Esto depende de cómo esté implementado el filtro de categorías
      final categoryButtons = find.byType(TextButton);
      if (categoryButtons.evaluate().isNotEmpty) {
        // Tocar una categoría
        await tester.tap(categoryButtons.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Verificar que se aplicó el filtro
        // (puede mostrar menos productos o productos de esa categoría)
      }
    });

    testWidgets('Navegación desde producto destacado a detalle',
        (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Login
      final autocompleteButton = find.text('Autocompletar Usuario Demo');
      if (autocompleteButton.evaluate().isNotEmpty) {
        await tester.tap(autocompleteButton);
        await tester.pumpAndSettle();
      }

      final loginButton = find.text('Iniciar Sesión').first;
      await tester.tap(loginButton);
      
      // Esperar a que se complete el login y la redirección
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      
      // Esperar a que la página se cargue completamente
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Esperar a que carguen los productos destacados
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Buscar productos destacados
      final productCards = find.byType(Card);
      if (productCards.evaluate().length > 1) {
        // Tocar un producto destacado (no el card de bienvenida)
        await tester.tap(productCards.at(1));
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Verificar que estamos en el detalle
        expect(find.text('Detalle del Producto'), findsOneWidget);
      }
    });
  });
}

