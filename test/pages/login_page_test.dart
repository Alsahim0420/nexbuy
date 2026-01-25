import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:go_router/go_router.dart';
import 'package:nexbuy/pages/login_page.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_bloc.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_state.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_event.dart';

import 'login_page_test.mocks.dart';

@GenerateMocks([AuthBloc])
void main() {
  group('LoginPage', () {
    late MockAuthBloc mockAuthBloc;

    setUp(() {
      mockAuthBloc = MockAuthBloc();
      when(mockAuthBloc.state).thenReturn(AuthInitial());
      when(mockAuthBloc.stream).thenAnswer((_) => const Stream.empty());
    });

    Widget createWidgetUnderTest() {
      return MaterialApp.router(
        routerConfig: GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => BlocProvider<AuthBloc>.value(
                value: mockAuthBloc,
                child: const LoginPage(),
              ),
            ),
            GoRoute(
              path: '/register',
              builder: (context, state) =>
                  const Scaffold(body: Text('Register Page')),
            ),
            GoRoute(
              path: '/home',
              builder: (context, state) =>
                  const Scaffold(body: Text('Home Page')),
            ),
          ],
        ),
      );
    }

    testWidgets('debe mostrar el título "Iniciar Sesión"', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('Iniciar Sesión'), findsOneWidget);
    });

    testWidgets('debe mostrar campos de email y contraseña', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.byType(TextFormField), findsNWidgets(2));
    });

    testWidgets('debe mostrar botón de login', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('Iniciar Sesión'), findsWidgets);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('debe mostrar link a registro', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('Regístrate aquí'), findsOneWidget);
    });

    testWidgets('debe validar email requerido', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      final emailField = find.byType(TextFormField).first;
      await tester.tap(emailField);
      await tester.pumpAndSettle();

      await tester.enterText(emailField, '');
      await tester.tap(find.text('Iniciar Sesión'));
      await tester.pumpAndSettle();

      expect(find.text('El email es requerido'), findsOneWidget);
    });

    testWidgets('debe validar formato de email', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      final emailField = find.byType(TextFormField).first;
      await tester.tap(emailField);
      await tester.pumpAndSettle();

      await tester.enterText(emailField, 'invalid-email');
      await tester.tap(find.text('Iniciar Sesión'));
      await tester.pumpAndSettle();

      expect(find.text('Ingresa un email válido'), findsOneWidget);
    });

    testWidgets('debe mostrar/ocultar contraseña al tocar el icono', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      final passwordField = find.byType(TextFormField).last;
      await tester.tap(passwordField);
      await tester.pumpAndSettle();

      await tester.enterText(passwordField, 'password123');

      final obscureIcon = find.byIcon(Icons.visibility);
      expect(obscureIcon, findsOneWidget);

      await tester.tap(obscureIcon);
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.visibility_off), findsOneWidget);
    });

    testWidgets('debe llamar a AuthBloc cuando se envía el formulario válido', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      final emailField = find.byType(TextFormField).first;
      final passwordField = find.byType(TextFormField).last;

      await tester.enterText(emailField, 'test@example.com');
      await tester.enterText(passwordField, 'password123');
      await tester.pumpAndSettle();

      await tester.tap(find.text('Iniciar Sesión'));
      await tester.pumpAndSettle();

      verify(mockAuthBloc.add(argThat(isA<LoginRequested>()))).called(1);
    });

    testWidgets('debe mostrar botón de autocompletar usuario demo', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('Autocompletar Usuario Demo'), findsOneWidget);
    });
  });
}
