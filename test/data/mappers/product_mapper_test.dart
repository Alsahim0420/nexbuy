import 'package:test/test.dart';
import 'package:nexbuy/data/mappers/product_mapper.dart';
import 'package:nexbuy/data/models/product_model.dart';

void main() {
  group('ProductMapper', () {
    test('fromJson debe convertir Map a ProductModel', () {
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

      final product = ProductMapper.fromJson(json);

      expect(product, isA<ProductModel>());
      expect(product.id, 1);
      expect(product.title, 'Test Product');
      expect(product.price, 99.99);
      expect(product.description, 'Test Description');
      expect(product.category, 'electronics');
      expect(product.image, 'https://example.com/image.jpg');
      expect(product.rating.rate, 4.5);
      expect(product.rating.count, 100);
    });

    test('fromJson debe manejar precios como int', () {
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

      final product = ProductMapper.fromJson(json);

      expect(product.price, 99.0);
    });
  });
}
