import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:go_router/go_router.dart';
import 'package:nexbuy/pages/home_page.dart';
import 'package:nexbuy/presentation/bloc/product/product_bloc.dart';
import 'package:nexbuy/presentation/bloc/product/product_state.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_bloc.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_state.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_bloc.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_state.dart';
import '../helpers/test_helpers.dart';

import 'home_page_test.mocks.dart';

@GenerateMocks([ProductBloc, CartBloc, AuthBloc])
void main() {
  group('HomePage', () {
    late MockProductBloc mockProductBloc;
    late MockCartBloc mockCartBloc;
    late MockAuthBloc mockAuthBloc;

    setUp(() {
      mockProductBloc = MockProductBloc();
      mockCartBloc = MockCartBloc();
      mockAuthBloc = MockAuthBloc();

      when(mockProductBloc.state).thenReturn(ProductInitial());
      when(mockProductBloc.stream).thenAnswer((_) => const Stream.empty());
      when(mockCartBloc.state).thenReturn(CartInitial());
      when(mockCartBloc.stream).thenAnswer((_) => const Stream.empty());
      when(mockAuthBloc.state).thenReturn(AuthInitial());
      when(mockAuthBloc.stream).thenAnswer((_) => const Stream.empty());
    });

    Widget createWidgetUnderTest() {
      return MaterialApp.router(
        routerConfig: GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => MultiBlocProvider(
                providers: [
                  BlocProvider<ProductBloc>.value(value: mockProductBloc),
                  BlocProvider<CartBloc>.value(value: mockCartBloc),
                  BlocProvider<AuthBloc>.value(value: mockAuthBloc),
                ],
                child: const HomePage(),
              ),
            ),
            GoRoute(
              path: '/catalog',
              builder: (context, state) =>
                  const Scaffold(body: Text('Catalog Page')),
            ),
            GoRoute(
              path: '/search',
              builder: (context, state) =>
                  const Scaffold(body: Text('Search Page')),
            ),
            GoRoute(
              path: '/cart',
              builder: (context, state) =>
                  const Scaffold(body: Text('Cart Page')),
            ),
          ],
        ),
      );
    }

    testWidgets('debe mostrar el título "NexBuy"', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('NexBuy'), findsOneWidget);
    });

    testWidgets('debe mostrar banner de bienvenida', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('¡Bienvenido a NexBuy!'), findsOneWidget);
    });

    testWidgets('debe mostrar botones de acción rápida', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('Ver Catálogo'), findsOneWidget);
      expect(find.text('Buscar'), findsOneWidget);
    });

    testWidgets('debe mostrar título de productos destacados', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('Productos Destacados'), findsOneWidget);
    });

    testWidgets('debe mostrar indicador de carga cuando está cargando', (
      WidgetTester tester,
    ) async {
      when(mockProductBloc.state).thenReturn(ProductLoading());

      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('debe mostrar productos cuando están cargados', (
      WidgetTester tester,
    ) async {
      final products = getTestProducts();
      when(mockProductBloc.state).thenReturn(FeaturedProductsLoaded(products));

      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('Productos Destacados'), findsOneWidget);
    });

    testWidgets('debe mostrar icono de carrito en el AppBar', (
      WidgetTester tester,
    ) async {
      when(
        mockCartBloc.state,
      ).thenReturn(CartLoaded(items: [], total: 0.0, itemCount: 0));

      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
    });
  });
}
