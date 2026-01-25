import 'package:test/test.dart';
import '../../../bin/models/product_model.dart' as bin;

void main() {
  group('ProductModel', () {
    test('debe crear un ProductModel correctamente', () {
      final product = bin.ProductModel(
        id: 1,
        title: 'Test Product',
        price: 99.99,
        description: 'Test Description',
        category: 'electronics',
        image: 'https://example.com/image.jpg',
        rating: bin.ProductRating(rate: 4.5, count: 100),
      );

      expect(product.id, 1);
      expect(product.title, 'Test Product');
      expect(product.price, 99.99);
      expect(product.description, 'Test Description');
      expect(product.category, 'electronics');
      expect(product.image, 'https://example.com/image.jpg');
      expect(product.rating.rate, 4.5);
      expect(product.rating.count, 100);
    });

    test('debe crear un ProductModel desde JSON', () {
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

      final product = bin.ProductModel.fromJson(json);

      expect(product.id, 1);
      expect(product.title, 'Test Product');
      expect(product.price, 99.99);
      expect(product.description, 'Test Description');
      expect(product.category, 'electronics');
      expect(product.image, 'https://example.com/image.jpg');
      expect(product.rating.rate, 4.5);
      expect(product.rating.count, 100);
    });

    test('debe convertir un ProductModel a JSON', () {
      final product = bin.ProductModel(
        id: 1,
        title: 'Test Product',
        price: 99.99,
        description: 'Test Description',
        category: 'electronics',
        image: 'https://example.com/image.jpg',
        rating: bin.ProductRating(rate: 4.5, count: 100),
      );

      final json = product.toJson();

      expect(json['id'], 1);
      expect(json['title'], 'Test Product');
      expect(json['price'], 99.99);
      expect(json['description'], 'Test Description');
      expect(json['category'], 'electronics');
      expect(json['image'], 'https://example.com/image.jpg');
      expect(json['rating']['rate'], 4.5);
      expect(json['rating']['count'], 100);
    });

    test('debe manejar precios como int en JSON', () {
      final json = {
        'id': 1,
        'title': 'Test Product',
        'price': 99, // int en lugar de double
        'description': 'Test Description',
        'category': 'electronics',
        'image': 'https://example.com/image.jpg',
        'rating': {
          'rate': 4.5,
          'count': 100,
        },
      };

      final product = bin.ProductModel.fromJson(json);
      expect(product.price, 99.0);
    });
  });

  group('ProductRating', () {
    test('debe crear un ProductRating correctamente', () {
      final rating = bin.ProductRating(rate: 4.5, count: 100);
      expect(rating.rate, 4.5);
      expect(rating.count, 100);
    });

    test('debe crear un ProductRating desde JSON', () {
      final json = {
        'rate': 4.5,
        'count': 100,
      };

      final rating = bin.ProductRating.fromJson(json);
      expect(rating.rate, 4.5);
      expect(rating.count, 100);
    });

    test('debe convertir un ProductRating a JSON', () {
      final rating = bin.ProductRating(rate: 4.5, count: 100);
      final json = rating.toJson();

      expect(json['rate'], 4.5);
      expect(json['count'], 100);
    });
  });
}
