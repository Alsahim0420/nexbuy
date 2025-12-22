import 'package:flutter_test/flutter_test.dart';
import 'package:nexbuy/data/models/product_model.dart';
import 'package:nexbuy/domain/entities/product.dart';

void main() {
  group('ProductModel', () {
    const tProductModel = ProductModel(
      id: 1,
      title: 'Test Product',
      price: 99.99,
      description: 'Test Description',
      category: 'electronics',
      image: 'https://example.com/image.jpg',
      rating: ProductRating(rate: 4.5, count: 100),
    );

    test('debe ser una subclase de Product', () {
      expect(tProductModel, isA<Product>());
    });

    test('fromJson debe crear un ProductModel desde JSON', () {
      // arrange
      final json = {
        'id': 1,
        'title': 'Test Product',
        'price': 99.99,
        'description': 'Test Description',
        'category': 'electronics',
        'image': 'https://example.com/image.jpg',
        'rating': {
          'rate': 4.5,
          'count': 100,
        },
      };

      // act
      final result = ProductModel.fromJson(json);

      // assert
      expect(result.id, 1);
      expect(result.title, 'Test Product');
      expect(result.price, 99.99);
      expect(result.description, 'Test Description');
      expect(result.category, 'electronics');
      expect(result.image, 'https://example.com/image.jpg');
      expect(result.rating.rate, 4.5);
      expect(result.rating.count, 100);
    });

    test('toJson debe convertir un ProductModel a JSON', () {
      // act
      final result = tProductModel.toJson();

      // assert
      expect(result['id'], 1);
      expect(result['title'], 'Test Product');
      expect(result['price'], 99.99);
      expect(result['description'], 'Test Description');
      expect(result['category'], 'electronics');
      expect(result['image'], 'https://example.com/image.jpg');
      expect(result['rating']['rate'], 4.5);
      expect(result['rating']['count'], 100);
    });

    test('copyWith debe crear una nueva instancia con valores actualizados', () {
      // act
      final result = tProductModel.copyWith(
        title: 'Updated Title',
        price: 149.99,
      );

      // assert
      expect(result.id, tProductModel.id);
      expect(result.title, 'Updated Title');
      expect(result.price, 149.99);
      expect(result.description, tProductModel.description);
      expect(result.category, tProductModel.category);
      expect(result.image, tProductModel.image);
      expect(result.rating, tProductModel.rating);
    });

    test('copyWith debe mantener valores originales cuando no se proporcionan', () {
      // act
      final result = tProductModel.copyWith();

      // assert
      expect(result, equals(tProductModel));
    });
  });
}

