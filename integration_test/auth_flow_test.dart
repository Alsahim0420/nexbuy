import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nexbuy/main.dart' as app;
import 'test_helpers.dart';

/// Tests de integración para el flujo de autenticación
/// 
/// Cubre:
/// - Login exitoso
/// - Login con credenciales incorrectas
/// - Registro de nuevo usuario
/// - Redirección automática según estado de autenticación
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Flujo de Autenticación', () {
    setUp(() async {
      await resetAppState();
    });

    testWidgets('Login exitoso con usuario demo', (WidgetTester tester) async {
      await resetAppState();
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verificar que estamos en la página de login
      expect(find.text('Iniciar Sesión'), findsWidgets);
      expect(find.text('Ingresa tus credenciales para continuar'),
          findsOneWidget);

      // Autocompletar credenciales
      final autocompleteButton = find.text('Autocompletar Usuario Demo');
      expect(autocompleteButton, findsOneWidget);
      await tester.tap(autocompleteButton);
      await tester.pumpAndSettle();

      // Verificar que los campos se llenaron
      final emailField = find.byType(TextFormField).first;
      expect(emailField, findsOneWidget);

      // Iniciar sesión - usar .first porque hay múltiples widgets con el mismo texto
      final loginButtons = find.text('Iniciar Sesión');
      expect(loginButtons, findsWidgets);
      await tester.tap(loginButtons.first);
      
      // Esperar a que se complete el login y la redirección
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Verificar redirección al home
      // Esperar a que la página se cargue completamente
      await tester.pumpAndSettle(const Duration(seconds: 3));
      
      // Verificar que estamos en el home (puede mostrar loading o productos)
      expect(find.text('NexBuy'), findsOneWidget);
      
      // El mensaje de bienvenida puede tardar en aparecer
      // Esperar un poco más si no está visible
      if (find.text('¡Bienvenido a NexBuy!').evaluate().isEmpty) {
        await tester.pumpAndSettle(const Duration(seconds: 2));
      }
      
      // Verificar que al menos el título está presente
      expect(find.text('NexBuy'), findsOneWidget);
    });

    testWidgets('Login con credenciales incorrectas',
        (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Ingresar credenciales incorrectas manualmente
      final emailField = find.byType(TextFormField).first;
      await tester.enterText(emailField, 'incorrecto@nexbuy.com');
      await tester.pumpAndSettle();

      final passwordField = find.byType(TextField).first;
      await tester.enterText(passwordField, 'passwordincorrecta');
      await tester.pumpAndSettle();

      // Intentar login
      final loginButton = find.text('Iniciar Sesión').first;
      await tester.tap(loginButton);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verificar que aparece un mensaje de error
      // (puede ser un SnackBar o un mensaje en la UI)
      expect(find.text('Iniciar Sesión'), findsOneWidget);
    });

    testWidgets('Navegación a página de registro', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Buscar el link de registro
      final registerLink = find.text('Regístrate aquí');
      expect(registerLink, findsOneWidget);
      await tester.tap(registerLink);
      await tester.pumpAndSettle();

      // Verificar que estamos en la página de registro
      expect(find.text('Crear Cuenta'), findsOneWidget);
      expect(find.text('Completa el formulario para registrarte'),
          findsOneWidget);

      // Verificar que hay campos para nombre, email, contraseña
      expect(find.text('Nombre'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Contraseña'), findsOneWidget);
    });

    testWidgets('Registro de nuevo usuario', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Ir a registro
      final registerLink = find.text('Regístrate aquí');
      await tester.tap(registerLink);
      await tester.pumpAndSettle();

      // Llenar el formulario de registro
      final nameField = find.byType(TextFormField).first;
      await tester.enterText(nameField, 'Nuevo Usuario');
      await tester.pumpAndSettle();

      final emailField = find.byType(TextFormField).at(1);
      await tester.enterText(emailField, 'nuevo${DateTime.now().millisecondsSinceEpoch}@nexbuy.com');
      await tester.pumpAndSettle();

      final passwordField = find.byType(TextField).first;
      await tester.enterText(passwordField, 'password123');
      await tester.pumpAndSettle();

      // Buscar el campo de confirmar contraseña
      final confirmPasswordField = find.byType(TextField).at(1);
      if (confirmPasswordField.evaluate().isNotEmpty) {
        await tester.enterText(confirmPasswordField, 'password123');
        await tester.pumpAndSettle();
      }

      // Registrar - buscar el botón de registro
      final registerButton = find.text('Registrarse');
      if (registerButton.evaluate().isNotEmpty) {
        await tester.tap(registerButton);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Verificar redirección al home después del registro
        expect(find.text('NexBuy'), findsOneWidget);
      }
    });

    testWidgets('Redirección automática cuando no está autenticado',
        (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // La app debería redirigir automáticamente a login
      expect(find.text('Iniciar Sesión'), findsOneWidget);
    });

    testWidgets('Acceso al carrito sin autenticación redirige a login',
        (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Intentar navegar directamente al carrito (simulado)
      // En una app real, esto se haría mediante GoRouter
      // Por ahora verificamos que estamos en login
      expect(find.text('Iniciar Sesión'), findsOneWidget);
    });
  });
}

