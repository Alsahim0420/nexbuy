import 'package:flutter_test/flutter_test.dart';
import 'package:nexbuy/domain/entities/cart_item.dart';
import 'package:nexbuy/domain/entities/product.dart';

void main() {
  group('CartItem', () {
    const tProduct = Product(
      id: 1,
      title: 'Test Product',
      price: 10.0,
      description: 'Test Description',
      category: 'electronics',
      image: 'https://example.com/image.jpg',
      rating: ProductRating(rate: 4.5, count: 100),
    );

    const tCartItem = CartItem(
      product: tProduct,
      quantity: 2,
    );

    test('debe ser una subclase de Equatable', () {
      expect(tCartItem, isA<CartItem>());
    });

    test('debe calcular el total correctamente', () {
      expect(tCartItem.total, 20.0);
    });

    test('debe retornar las props correctas', () {
      expect(tCartItem.props, [tCartItem.product, tCartItem.quantity]);
    });

    test('debe ser igual cuando las propiedades son iguales', () {
      const tCartItem2 = CartItem(
        product: tProduct,
        quantity: 2,
      );

      expect(tCartItem, equals(tCartItem2));
    });

    test('no debe ser igual cuando las propiedades son diferentes', () {
      const tCartItem2 = CartItem(
        product: tProduct,
        quantity: 3,
      );

      expect(tCartItem, isNot(equals(tCartItem2)));
    });

    test('copyWith debe crear una nueva instancia con valores actualizados', () {
      const newProduct = Product(
        id: 2,
        title: 'New Product',
        price: 20.0,
        description: 'New Description',
        category: 'clothing',
        image: 'https://example.com/new.jpg',
        rating: ProductRating(rate: 4.0, count: 50),
      );

      final updatedItem = tCartItem.copyWith(
        product: newProduct,
        quantity: 5,
      );

      expect(updatedItem.product, equals(newProduct));
      expect(updatedItem.quantity, 5);
      expect(updatedItem.total, 100.0);
    });

    test('copyWith debe mantener valores originales cuando no se proporcionan', () {
      final updatedItem = tCartItem.copyWith();

      expect(updatedItem.product, equals(tProduct));
      expect(updatedItem.quantity, 2);
    });
  });
}

