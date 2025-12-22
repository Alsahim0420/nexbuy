import 'package:flutter_test/flutter_test.dart';
import 'package:nexbuy/domain/entities/product.dart';

void main() {
  group('Product', () {
    const tProductRating = ProductRating(rate: 4.5, count: 100);
    const tProduct = Product(
      id: 1,
      title: 'Test Product',
      price: 99.99,
      description: 'Test Description',
      category: 'electronics',
      image: 'https://example.com/image.jpg',
      rating: tProductRating,
    );

    test('debe ser una subclase de Equatable', () {
      expect(tProduct, isA<Product>());
    });

    test('debe retornar las props correctas', () {
      expect(tProduct.props, [
        tProduct.id,
        tProduct.title,
        tProduct.price,
        tProduct.description,
        tProduct.category,
        tProduct.image,
        tProduct.rating,
      ]);
    });

    test('debe ser igual cuando las propiedades son iguales', () {
      const tProduct2 = Product(
        id: 1,
        title: 'Test Product',
        price: 99.99,
        description: 'Test Description',
        category: 'electronics',
        image: 'https://example.com/image.jpg',
        rating: tProductRating,
      );

      expect(tProduct, equals(tProduct2));
    });

    test('no debe ser igual cuando las propiedades son diferentes', () {
      const tProduct2 = Product(
        id: 2,
        title: 'Test Product',
        price: 99.99,
        description: 'Test Description',
        category: 'electronics',
        image: 'https://example.com/image.jpg',
        rating: tProductRating,
      );

      expect(tProduct, isNot(equals(tProduct2)));
    });
  });

  group('ProductRating', () {
    const tRating = ProductRating(rate: 4.5, count: 100);

    test('debe ser una subclase de Equatable', () {
      expect(tRating, isA<ProductRating>());
    });

    test('debe retornar las props correctas', () {
      expect(tRating.props, [tRating.rate, tRating.count]);
    });

    test('debe ser igual cuando las propiedades son iguales', () {
      const tRating2 = ProductRating(rate: 4.5, count: 100);
      expect(tRating, equals(tRating2));
    });

    test('no debe ser igual cuando las propiedades son diferentes', () {
      const tRating2 = ProductRating(rate: 3.0, count: 50);
      expect(tRating, isNot(equals(tRating2)));
    });
  });
}

