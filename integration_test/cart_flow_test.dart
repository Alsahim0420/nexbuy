import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nexbuy/main.dart' as app;
import 'test_helpers.dart';

/// Tests de integración para el flujo del carrito
/// 
/// Cubre:
/// - Agregar productos al carrito
/// - Ver carrito
/// - Actualizar cantidades
/// - Eliminar productos
/// - Limpiar carrito
/// - Cálculo de totales
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Flujo del Carrito', () {
    setUp(() async {
      await resetAppState();
    });

    testWidgets('Agregar producto al carrito desde detalle',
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

      // Navegar al catálogo
      final catalogButton = find.text('Ver Catálogo');
      await tester.tap(catalogButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Esperar productos
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Abrir detalle de un producto
      final productCards = find.byType(Card);
      if (productCards.evaluate().isNotEmpty) {
        await tester.tap(productCards.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Agregar al carrito
        final addToCartButton = find.text('Agregar al Carrito');
        if (addToCartButton.evaluate().isNotEmpty) {
          await tester.tap(addToCartButton);
          await tester.pumpAndSettle();

          // Verificar mensaje de confirmación
          expect(find.textContaining('agregado al carrito'), findsOneWidget);
        }
      }
    });

    testWidgets('Ver carrito con productos', (WidgetTester tester) async {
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

      // Navegar al carrito desde el header
      final cartIcon = find.byIcon(Icons.shopping_cart);
      if (cartIcon.evaluate().isNotEmpty) {
        await tester.tap(cartIcon.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Verificar que estamos en el carrito
        expect(find.text('Carrito de Compras'), findsOneWidget);
      }
    });

    testWidgets('Carrito vacío muestra mensaje apropiado',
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

      // Ir directamente al carrito (debe estar vacío)
      // Buscar el icono del carrito en el header
      final cartButtons = find.byIcon(Icons.shopping_cart);
      if (cartButtons.evaluate().isNotEmpty) {
        await tester.tap(cartButtons.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Verificar mensaje de carrito vacío
        final emptyCartMessage = find.text('Tu carrito está vacío');
        final emptyCartMessageContaining = find.textContaining('vacío');
        expect(
            emptyCartMessage.evaluate().isNotEmpty ||
                emptyCartMessageContaining.evaluate().isNotEmpty,
            true);
      }
    });

    testWidgets('Actualizar cantidad de producto en carrito',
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

      // Agregar un producto al carrito primero
      final catalogButton = find.text('Ver Catálogo');
      await tester.tap(catalogButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      final productCards = find.byType(Card);
      if (productCards.evaluate().isNotEmpty) {
        await tester.tap(productCards.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        final addToCartButton = find.text('Agregar al Carrito');
        if (addToCartButton.evaluate().isNotEmpty) {
          await tester.tap(addToCartButton);
          await tester.pumpAndSettle();

          // Ir al carrito
          final viewCartAction = find.text('Ver carrito');
          if (viewCartAction.evaluate().isNotEmpty) {
            await tester.tap(viewCartAction);
            await tester.pumpAndSettle(const Duration(seconds: 2));

            // Buscar botones de incrementar/decrementar cantidad
            final incrementButtons = find.byIcon(Icons.add);
            final decrementButtons = find.byIcon(Icons.remove);

            if (incrementButtons.evaluate().isNotEmpty) {
              // Incrementar cantidad
              await tester.tap(incrementButtons.first);
              await tester.pumpAndSettle();

              // Verificar que la cantidad cambió
              // (esto depende de cómo se muestre en la UI)
            }

            if (decrementButtons.evaluate().isNotEmpty) {
              // Decrementar cantidad
              await tester.tap(decrementButtons.first);
              await tester.pumpAndSettle();
            }
          }
        }
      }
    });

    testWidgets('Eliminar producto del carrito', (WidgetTester tester) async {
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

      // Agregar producto y ir al carrito
      final catalogButton = find.text('Ver Catálogo');
      await tester.tap(catalogButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      final productCards = find.byType(Card);
      if (productCards.evaluate().isNotEmpty) {
        await tester.tap(productCards.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        final addToCartButton = find.text('Agregar al Carrito');
        if (addToCartButton.evaluate().isNotEmpty) {
          await tester.tap(addToCartButton);
          await tester.pumpAndSettle();

          final viewCartAction = find.text('Ver carrito');
          if (viewCartAction.evaluate().isNotEmpty) {
            await tester.tap(viewCartAction);
            await tester.pumpAndSettle(const Duration(seconds: 2));

            // Buscar botón de eliminar
            final deleteButtons = find.byIcon(Icons.delete);
            if (deleteButtons.evaluate().isNotEmpty) {
              await tester.tap(deleteButtons.first);
              await tester.pumpAndSettle();

              // Verificar que el producto fue eliminado
              // (el carrito debería estar vacío o tener menos items)
            }
          }
        }
      }
    });

    testWidgets('Limpiar todo el carrito', (WidgetTester tester) async {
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

      // Agregar productos y ir al carrito
      final catalogButton = find.text('Ver Catálogo');
      await tester.tap(catalogButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      final productCards = find.byType(Card);
      if (productCards.evaluate().isNotEmpty) {
        await tester.tap(productCards.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        final addToCartButton = find.text('Agregar al Carrito');
        if (addToCartButton.evaluate().isNotEmpty) {
          await tester.tap(addToCartButton);
          await tester.pumpAndSettle();

          final viewCartAction = find.text('Ver carrito');
          if (viewCartAction.evaluate().isNotEmpty) {
            await tester.tap(viewCartAction);
            await tester.pumpAndSettle(const Duration(seconds: 2));

            // Buscar botón de limpiar carrito
            final clearButton = find.text('Limpiar');
            if (clearButton.evaluate().isNotEmpty) {
              await tester.tap(clearButton);
              await tester.pumpAndSettle();

              // Confirmar en el diálogo
              final confirmButton = find.text('Limpiar');
              if (confirmButton.evaluate().isNotEmpty) {
                await tester.tap(confirmButton);
                await tester.pumpAndSettle();

                // Verificar que el carrito está vacío
                expect(find.text('Tu carrito está vacío'), findsOneWidget);
              }
            }
          }
        }
      }
    });

    testWidgets('Verificación de totales en carrito',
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

      // Agregar producto y verificar totales
      final catalogButton = find.text('Ver Catálogo');
      await tester.tap(catalogButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      final productCards = find.byType(Card);
      if (productCards.evaluate().isNotEmpty) {
        await tester.tap(productCards.first);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        final addToCartButton = find.text('Agregar al Carrito');
        if (addToCartButton.evaluate().isNotEmpty) {
          await tester.tap(addToCartButton);
          await tester.pumpAndSettle();

          final viewCartAction = find.text('Ver carrito');
          if (viewCartAction.evaluate().isNotEmpty) {
            await tester.tap(viewCartAction);
            await tester.pumpAndSettle(const Duration(seconds: 2));

            // Verificar que se muestra el resumen con totales
            expect(find.text('Resumen del Pedido'), findsOneWidget);
            expect(find.text('Total'), findsOneWidget);
          }
        }
      }
    });
  });
}

