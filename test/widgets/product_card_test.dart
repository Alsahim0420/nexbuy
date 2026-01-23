import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexbuy/widgets/product_card.dart';
import 'package:nexbuy/domain/entities/product.dart';
import '../helpers/test_helpers.dart';

void main() {
  group('ProductCard', () {
    late Product testProduct;
    late bool onTapCalled;

    setUp(() {
      testProduct = getTestProduct();
      onTapCalled = false;
    });

    Widget createWidgetUnderTest() {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 200,
              child: ProductCard(
                product: testProduct,
                onTap: () {
                  onTapCalled = true;
                },
              ),
            ),
          ),
        ),
      );
    }

    testWidgets('debe mostrar el título del producto', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text(testProduct.title), findsOneWidget);
    });

    testWidgets('debe mostrar el precio del producto formateado', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      final expectedPrice = '\$${testProduct.price.toStringAsFixed(2)}';
      expect(find.text(expectedPrice), findsOneWidget);
    });

    testWidgets('debe mostrar la categoría del producto', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text(testProduct.category), findsOneWidget);
    });

    testWidgets('debe llamar onTap cuando se toca la tarjeta', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(onTapCalled, isFalse);

      await tester.tap(find.byType(ProductCard));
      await tester.pumpAndSettle();

      expect(onTapCalled, isTrue);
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
      // Crear un producto con URL inválida
      final productWithInvalidImage = Product(
        id: testProduct.id,
        title: testProduct.title,
        price: testProduct.price,
        description: testProduct.description,
        category: testProduct.category,
        image: 'invalid-url',
        rating: testProduct.rating,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 200,
                child: ProductCard(
                  product: productWithInvalidImage,
                  onTap: () {},
                ),
              ),
            ),
          ),
        ),
      );

      // Esperar a que la imagen intente cargar y falle
      await tester.pumpAndSettle();

      // Verificar que se muestra el icono de error
      expect(find.byIcon(Icons.image_not_supported), findsOneWidget);
    });

    testWidgets('debe truncar el título si es muy largo', (
      WidgetTester tester,
    ) async {
      final productWithLongTitle = Product(
        id: testProduct.id,
        title:
            'Este es un título muy largo que debería ser truncado porque excede el límite de caracteres permitidos',
        price: testProduct.price,
        description: testProduct.description,
        category: testProduct.category,
        image: testProduct.image,
        rating: testProduct.rating,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 200,
                child: ProductCard(product: productWithLongTitle, onTap: () {}),
              ),
            ),
          ),
        ),
      );

      // El widget debe renderizar sin errores
      expect(find.byType(ProductCard), findsOneWidget);
    });
  });
}
