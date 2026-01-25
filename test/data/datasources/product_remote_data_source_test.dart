import 'dart:convert';
import 'package:test/test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/data/datasources/product_remote_data_source.dart';
import 'package:nexbuy/data/models/product_model.dart';

import 'product_remote_data_source_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  group('ProductRemoteDataSourceImpl', () {
    late ProductRemoteDataSourceImpl dataSource;
    late MockClient mockClient;

    setUp(() {
      mockClient = MockClient();
      dataSource = ProductRemoteDataSourceImpl(client: mockClient);
    });

    group('getAllProducts', () {
      test('debe retornar lista de productos cuando la respuesta es exitosa', () async {
        final jsonResponse = [
          {
            'id': 1,
            'title': 'Test Product',
            'price': 99.99,
            'description': 'Test Description',
            'category': 'electronics',
            'image': 'https://example.com/image.jpg',
            'rating': {'rate': 4.5, 'count': 100},
          },
        ];

        when(mockClient.get(any)).thenAnswer(
          (_) async => http.Response(jsonEncode(jsonResponse), 200),
        );

        final result = await dataSource.getAllProducts();

        expect(result, isA<List<ProductModel>>());
        expect(result.length, 1);
        expect(result[0].id, 1);
        expect(result[0].title, 'Test Product');
      });

      test('debe lanzar excepción cuando el status code no es 200', () async {
        when(mockClient.get(any)).thenAnswer(
          (_) async => http.Response('Not Found', 404),
        );

        expect(
          () => dataSource.getAllProducts(),
          throwsA(isA<Exception>()),
        );
      });

      test('debe lanzar excepción cuando hay error de conexión', () async {
        when(mockClient.get(any)).thenThrow(Exception('Connection error'));

        expect(
          () => dataSource.getAllProducts(),
          throwsA(isA<Exception>()),
        );
      });
    });

    group('getProductById', () {
      test('debe retornar un producto cuando la respuesta es exitosa', () async {
        final jsonResponse = {
          'id': 1,
          'title': 'Test Product',
          'price': 99.99,
          'description': 'Test Description',
          'category': 'electronics',
          'image': 'https://example.com/image.jpg',
          'rating': {'rate': 4.5, 'count': 100},
        };

        when(mockClient.get(any)).thenAnswer(
          (_) async => http.Response(jsonEncode(jsonResponse), 200),
        );

        final result = await dataSource.getProductById(1);

        expect(result, isA<ProductModel>());
        expect(result.id, 1);
        expect(result.title, 'Test Product');
      });

      test('debe lanzar excepción cuando el status code no es 200', () async {
        when(mockClient.get(any)).thenAnswer(
          (_) async => http.Response('Not Found', 404),
        );

        expect(
          () => dataSource.getProductById(1),
          throwsA(isA<Exception>()),
        );
      });
    });

    group('getCategories', () {
      test('debe retornar lista de categorías cuando la respuesta es exitosa', () async {
        final jsonResponse = ['electronics', 'jewelery', 'men\'s clothing'];

        when(mockClient.get(any)).thenAnswer(
          (_) async => http.Response(jsonEncode(jsonResponse), 200),
        );

        final result = await dataSource.getCategories();

        expect(result, isA<List<String>>());
        expect(result.length, 3);
        expect(result[0], 'electronics');
      });

      test('debe lanzar excepción cuando el status code no es 200', () async {
        when(mockClient.get(any)).thenAnswer(
          (_) async => http.Response('Not Found', 404),
        );

        expect(
          () => dataSource.getCategories(),
          throwsA(isA<Exception>()),
        );
      });
    });

    group('getProductsByCategory', () {
      test('debe retornar lista de productos cuando la respuesta es exitosa', () async {
        final jsonResponse = [
          {
            'id': 1,
            'title': 'Test Product',
            'price': 99.99,
            'description': 'Test Description',
            'category': 'electronics',
            'image': 'https://example.com/image.jpg',
            'rating': {'rate': 4.5, 'count': 100},
          },
        ];

        when(mockClient.get(any)).thenAnswer(
          (_) async => http.Response(jsonEncode(jsonResponse), 200),
        );

        final result = await dataSource.getProductsByCategory('electronics');

        expect(result, isA<List<ProductModel>>());
        expect(result.length, 1);
        expect(result[0].category, 'electronics');
      });

      test('debe lanzar excepción cuando el status code no es 200', () async {
        when(mockClient.get(any)).thenAnswer(
          (_) async => http.Response('Not Found', 404),
        );

        expect(
          () => dataSource.getProductsByCategory('electronics'),
          throwsA(isA<Exception>()),
        );
      });
    });
  });
}
