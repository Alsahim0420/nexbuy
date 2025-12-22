import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/widgets/cart_item_widget.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_bloc.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_state.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_event.dart';
import 'package:nexbuy/domain/entities/cart_item.dart';
import 'package:nexbuy/domain/entities/product.dart';
import '../helpers/test_helpers.dart';

import 'cart_item_widget_test.mocks.dart';

@GenerateNiceMocks([MockSpec<CartBloc>()])
void main() {
  group('CartItemWidget', () {
    late CartItem testCartItem;
    late MockCartBloc mockCartBloc;

    setUp(() {
      testCartItem = getTestCartItem();
      mockCartBloc = MockCartBloc();
      // Mockear el stream del bloc
      when(
        mockCartBloc.stream,
      ).thenAnswer((_) => const Stream<CartState>.empty());
      when(mockCartBloc.state).thenReturn(CartInitial());
    });

    Widget createWidgetUnderTest() {
      return MaterialApp(
        home: Scaffold(
          body: BlocProvider<CartBloc>.value(
            value: mockCartBloc,
            child: CartItemWidget(item: testCartItem),
          ),
        ),
      );
    }

    testWidgets('debe mostrar el título del producto', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text(testCartItem.product.title), findsOneWidget);
    });

    testWidgets('debe mostrar el precio del producto formateado', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      final expectedPrice =
          '\$${testCartItem.product.price.toStringAsFixed(2)}';
      expect(find.text(expectedPrice), findsOneWidget);
    });

    testWidgets('debe mostrar la categoría del producto', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text(testCartItem.product.category), findsOneWidget);
    });

    testWidgets('debe mostrar la cantidad del item', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text(testCartItem.quantity.toString()), findsOneWidget);
    });

    testWidgets('debe mostrar la imagen del producto', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('debe mostrar un icono de error cuando la imagen falla', (
      WidgetTester tester,
    ) async {
      // Crear un cart item con URL de imagen inválida
      final cartItemWithInvalidImage = CartItem(
        product: Product(
          id: testCartItem.product.id,
          title: testCartItem.product.title,
          price: testCartItem.product.price,
          description: testCartItem.product.description,
          category: testCartItem.product.category,
          image: 'invalid-url',
          rating: testCartItem.product.rating,
        ),
        quantity: testCartItem.quantity,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BlocProvider<CartBloc>.value(
              value: mockCartBloc,
              child: CartItemWidget(item: cartItemWithInvalidImage),
            ),
          ),
        ),
      );

      // Esperar a que la imagen intente cargar y falle
      await tester.pumpAndSettle();

      // Verificar que se muestra el icono de error
      expect(find.byIcon(Icons.image_not_supported), findsOneWidget);
    });

    testWidgets(
      'debe llamar UpdateCartItem cuando se presiona el botón de aumentar cantidad',
      (WidgetTester tester) async {
        await tester.pumpWidget(createWidgetUnderTest());

        // Buscar el botón de agregar (icono add)
        final addButton = find.byIcon(Icons.add);
        expect(addButton, findsOneWidget);

        await tester.tap(addButton);
        await tester.pump();

        // Verificar que se llamó al bloc con el evento UpdateCartItem
        verify(
          mockCartBloc.add(
            UpdateCartItem(
              productId: testCartItem.product.id,
              quantity: testCartItem.quantity + 1,
            ),
          ),
        ).called(1);
      },
    );

    testWidgets(
      'debe llamar UpdateCartItem cuando se presiona el botón de disminuir cantidad y quantity > 1',
      (WidgetTester tester) async {
        // Crear un cart item con cantidad mayor a 1
        final cartItemWithMultipleQuantity = CartItem(
          product: testCartItem.product,
          quantity: 3,
        );

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: BlocProvider<CartBloc>.value(
                value: mockCartBloc,
                child: CartItemWidget(item: cartItemWithMultipleQuantity),
              ),
            ),
          ),
        );

        // Buscar el botón de disminuir (icono remove)
        final removeButton = find.byIcon(Icons.remove);
        expect(removeButton, findsOneWidget);

        await tester.tap(removeButton);
        await tester.pump();

        // Verificar que se llamó al bloc con el evento UpdateCartItem
        verify(
          mockCartBloc.add(
            UpdateCartItem(
              productId: cartItemWithMultipleQuantity.product.id,
              quantity: cartItemWithMultipleQuantity.quantity - 1,
            ),
          ),
        ).called(1);
      },
    );

    testWidgets(
      'debe llamar RemoveFromCart cuando se presiona el botón de disminuir cantidad y quantity == 1',
      (WidgetTester tester) async {
        // Crear un cart item con cantidad igual a 1
        final cartItemWithSingleQuantity = CartItem(
          product: testCartItem.product,
          quantity: 1,
        );

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: BlocProvider<CartBloc>.value(
                value: mockCartBloc,
                child: CartItemWidget(item: cartItemWithSingleQuantity),
              ),
            ),
          ),
        );

        // Buscar el botón de disminuir (icono remove)
        final removeButton = find.byIcon(Icons.remove);
        expect(removeButton, findsOneWidget);

        await tester.tap(removeButton);
        await tester.pump();

        // Verificar que se llamó al bloc con el evento RemoveFromCart
        verify(
          mockCartBloc.add(
            RemoveFromCart(cartItemWithSingleQuantity.product.id),
          ),
        ).called(1);
      },
    );

    testWidgets(
      'debe llamar RemoveFromCart cuando se presiona el botón de eliminar',
      (WidgetTester tester) async {
        await tester.pumpWidget(createWidgetUnderTest());

        // Buscar el botón de eliminar (icono delete_outline)
        final deleteButton = find.byIcon(Icons.delete_outline);
        expect(deleteButton, findsOneWidget);

        await tester.tap(deleteButton);
        await tester.pump();

        // Verificar que se llamó al bloc con el evento RemoveFromCart
        verify(
          mockCartBloc.add(RemoveFromCart(testCartItem.product.id)),
        ).called(1);
      },
    );

    testWidgets('debe mostrar todos los elementos requeridos', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Verificar que todos los elementos están presentes
      expect(find.text(testCartItem.product.title), findsOneWidget);
      expect(find.text(testCartItem.product.category), findsOneWidget);
      expect(find.text(testCartItem.quantity.toString()), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
      expect(find.byIcon(Icons.remove), findsOneWidget);
      expect(find.byIcon(Icons.delete_outline), findsOneWidget);
    });
  });
}
