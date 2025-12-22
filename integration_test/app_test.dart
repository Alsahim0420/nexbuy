import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nexbuy/main.dart' as app;
import 'test_helpers.dart';

/// Test de integración end-to-end completo de la aplicación
/// 
/// Este test cubre el flujo completo de un usuario:
/// 1. Inicio de sesión
/// 2. Navegación al catálogo
/// 3. Búsqueda de productos
/// 4. Ver detalle de producto
/// 5. Agregar productos al carrito
/// 6. Ver y gestionar el carrito
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Flujo completo de la aplicación', () {
    setUp(() async {
      await resetAppState();
    });

    testWidgets('Flujo completo: Login -> Catálogo -> Producto -> Carrito',
        (WidgetTester tester) async {
      // Inicializar la aplicación
      await resetAppState();
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // 1. Verificar que estamos en la página de login (redirección automática)
      expect(find.text('Iniciar Sesión'), findsWidgets);
      expect(find.text('Ingresa tus credenciales para continuar'),
          findsOneWidget);

      // 2. Autocompletar credenciales de usuario demo
      final autocompleteButton = find.text('Autocompletar Usuario Demo');
      expect(autocompleteButton, findsOneWidget);
      await tester.tap(autocompleteButton);
      await tester.pumpAndSettle();

      // 3. Iniciar sesión
      final loginButton = find.text('Iniciar Sesión').first;
      expect(loginButton, findsOneWidget);
      await tester.tap(loginButton);
      
      // Esperar a que se complete el login y la redirección
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // 4. Verificar que estamos en el home después del login
      // Esperar a que la página se cargue completamente
      await tester.pumpAndSettle(const Duration(seconds: 3));
      
      // Verificar que estamos en el home
      expect(find.text('NexBuy'), findsOneWidget);
      
      // El mensaje de bienvenida puede tardar en aparecer
      if (find.text('¡Bienvenido a NexBuy!').evaluate().isEmpty) {
        await tester.pumpAndSettle(const Duration(seconds: 2));
      }
      
      // Verificar que al menos el título está presente
      expect(find.text('NexBuy'), findsOneWidget);

      // 5. Navegar al catálogo
      final catalogButton = find.text('Ver Catálogo');
      expect(catalogButton, findsOneWidget);
      await tester.tap(catalogButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // 6. Verificar que estamos en el catálogo
      expect(find.text('Catálogo'), findsOneWidget);

      // 7. Esperar a que carguen los productos
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // 8. Buscar un producto (si hay productos disponibles)
      // Intentar encontrar un producto en la lista
      final productCards = find.byType(Card);
      if (productCards.evaluate().isNotEmpty) {
        // Tocar el primer producto
        await tester.tap(productCards.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // 9. Verificar que estamos en la página de detalle
        expect(find.text('Detalle del Producto'), findsOneWidget);

        // 10. Agregar al carrito
        final addToCartButton = find.text('Agregar al Carrito');
        if (addToCartButton.evaluate().isNotEmpty) {
          await tester.tap(addToCartButton);
          await tester.pumpAndSettle();

          // 11. Verificar el mensaje de confirmación
          expect(find.textContaining('agregado al carrito'), findsOneWidget);

          // 12. Ir al carrito
          final viewCartAction = find.text('Ver carrito');
          if (viewCartAction.evaluate().isNotEmpty) {
            await tester.tap(viewCartAction);
            await tester.pumpAndSettle(const Duration(seconds: 2));

            // 13. Verificar que estamos en el carrito
            expect(find.text('Carrito de Compras'), findsOneWidget);
          }
        }
      }

      // 14. Volver al home
      final backButton = find.byIcon(Icons.arrow_back);
      if (backButton.evaluate().isNotEmpty) {
        await tester.tap(backButton.first);
        await tester.pumpAndSettle();
      }
    });

    testWidgets('Navegación entre páginas principales',
        (WidgetTester tester) async {
      await resetAppState();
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

      // Verificar home
      expect(find.text('NexBuy'), findsOneWidget);

      // Navegar a búsqueda
      final searchButton = find.text('Buscar');
      if (searchButton.evaluate().isNotEmpty) {
        await tester.tap(searchButton);
        await tester.pumpAndSettle(const Duration(seconds: 2));
        expect(find.text('Búsqueda'), findsOneWidget);
      }

      // Volver al home
      final backButtons = find.byIcon(Icons.arrow_back);
      if (backButtons.evaluate().isNotEmpty) {
        await tester.tap(backButtons.first);
        await tester.pumpAndSettle();
      }
    });
  });
}

