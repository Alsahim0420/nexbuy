import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:go_router/go_router.dart';
import 'package:nexbuy/pages/home_page.dart';
import 'package:nexbuy/pages/catalog_page.dart';
import 'package:nexbuy/pages/product_detail_page.dart';
import 'package:nexbuy/pages/cart_page.dart';
import 'package:nexbuy/pages/login_page.dart';
import 'package:nexbuy/presentation/bloc/product/product_bloc.dart';
import 'package:nexbuy/presentation/bloc/product/product_state.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_bloc.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_state.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_event.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_bloc.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_state.dart';

import '../helpers/test_helpers.dart';
import 'app_flow_test.mocks.dart';

@GenerateMocks([ProductBloc, CartBloc, AuthBloc])
void main() {
  group('Flujo de Integración de la Aplicación', () {
    late MockProductBloc mockProductBloc;
    late MockCartBloc mockCartBloc;
    late MockAuthBloc mockAuthBloc;

    setUp(() {
      mockProductBloc = MockProductBloc();
      mockCartBloc = MockCartBloc();
      mockAuthBloc = MockAuthBloc();
    });

    Widget createApp() {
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
              builder: (context, state) => MultiBlocProvider(
                providers: [
                  BlocProvider<ProductBloc>.value(value: mockProductBloc),
                  BlocProvider<CartBloc>.value(value: mockCartBloc),
                ],
                child: const CatalogPage(),
              ),
            ),
            GoRoute(
              path: '/product/:id',
              builder: (context, state) {
                final id = int.parse(state.pathParameters['id']!);
                return MultiBlocProvider(
                  providers: [
                    BlocProvider<ProductBloc>.value(value: mockProductBloc),
                    BlocProvider<CartBloc>.value(value: mockCartBloc),
                    BlocProvider<AuthBloc>.value(value: mockAuthBloc),
                  ],
                  child: ProductDetailPage(productId: id),
                );
              },
            ),
            GoRoute(
              path: '/cart',
              builder: (context, state) => MultiBlocProvider(
                providers: [
                  BlocProvider<CartBloc>.value(value: mockCartBloc),
                  BlocProvider<AuthBloc>.value(value: mockAuthBloc),
                ],
                child: const CartPage(),
              ),
            ),
            GoRoute(
              path: '/login',
              builder: (context, state) => BlocProvider<AuthBloc>.value(
                value: mockAuthBloc,
                child: const LoginPage(),
              ),
            ),
          ],
        ),
      );
    }

    testWidgets('Flujo completo: Navegar de Home a Catalog', (
      WidgetTester tester,
    ) async {
      when(mockProductBloc.state).thenReturn(ProductInitial());
      when(mockProductBloc.stream).thenAnswer((_) => const Stream.empty());
      when(mockCartBloc.state).thenReturn(CartInitial());
      when(mockCartBloc.stream).thenAnswer((_) => const Stream.empty());
      when(mockAuthBloc.state).thenReturn(AuthInitial());
      when(mockAuthBloc.stream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(createApp());

      expect(find.text('NexBuy'), findsOneWidget);

      final catalogButton = find.text('Ver Catálogo');
      expect(catalogButton, findsOneWidget);

      await tester.tap(catalogButton);
      await tester.pumpAndSettle();

      expect(find.text('Catálogo'), findsOneWidget);
    });

    testWidgets('Flujo completo: Ver detalle de producto', (
      WidgetTester tester,
    ) async {
      final product = getTestProduct();
      when(mockProductBloc.state).thenReturn(ProductDetailLoaded(product));
      when(mockProductBloc.stream).thenAnswer((_) => const Stream.empty());
      when(mockCartBloc.state).thenReturn(CartInitial());
      when(mockCartBloc.stream).thenAnswer((_) => const Stream.empty());
      when(mockAuthBloc.state).thenReturn(Authenticated(getTestUser()));
      when(mockAuthBloc.stream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<ProductBloc>.value(value: mockProductBloc),
              BlocProvider<CartBloc>.value(value: mockCartBloc),
              BlocProvider<AuthBloc>.value(value: mockAuthBloc),
            ],
            child: ProductDetailPage(productId: 1),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Detalle del Producto'), findsOneWidget);
      expect(find.text(product.title), findsOneWidget);
    });

    testWidgets('Flujo completo: Agregar producto al carrito', (
      WidgetTester tester,
    ) async {
      final product = getTestProduct();
      when(mockProductBloc.state).thenReturn(ProductDetailLoaded(product));
      when(mockProductBloc.stream).thenAnswer((_) => const Stream.empty());
      when(
        mockCartBloc.state,
      ).thenReturn(CartLoaded(items: [], total: 0.0, itemCount: 0));
      when(mockCartBloc.stream).thenAnswer((_) => const Stream.empty());
      when(mockAuthBloc.state).thenReturn(Authenticated(getTestUser()));
      when(mockAuthBloc.stream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<ProductBloc>.value(value: mockProductBloc),
              BlocProvider<CartBloc>.value(value: mockCartBloc),
              BlocProvider<AuthBloc>.value(value: mockAuthBloc),
            ],
            child: ProductDetailPage(productId: 1),
          ),
        ),
      );

      await tester.pumpAndSettle();

      final addToCartButton = find.text('Agregar al Carrito');
      expect(addToCartButton, findsOneWidget);

      await tester.tap(addToCartButton);
      await tester.pumpAndSettle();

      verify(mockCartBloc.add(argThat(isA<AddToCart>()))).called(1);
    });

    testWidgets('Flujo completo: Ver carrito con productos', (
      WidgetTester tester,
    ) async {
      final cartItems = getTestCartItems();
      when(mockCartBloc.state).thenReturn(
        CartLoaded(
          items: cartItems,
          total: cartItems.fold(
            0.0,
            (sum, item) => sum + (item.product.price * item.quantity),
          ),
          itemCount: cartItems.fold(0, (sum, item) => sum + item.quantity),
        ),
      );
      when(mockCartBloc.stream).thenAnswer((_) => const Stream.empty());
      when(mockAuthBloc.state).thenReturn(Authenticated(getTestUser()));
      when(mockAuthBloc.stream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<CartBloc>.value(value: mockCartBloc),
              BlocProvider<AuthBloc>.value(value: mockAuthBloc),
            ],
            child: const CartPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Carrito de Compras'), findsOneWidget);
      expect(find.text('Resumen del Pedido'), findsOneWidget);
    });
  });
}
