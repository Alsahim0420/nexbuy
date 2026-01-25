import 'dart:convert';
import 'package:test/test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import '../../../bin/services/fake_store_service.dart';
import '../../../bin/services/api_error.dart';

import 'fake_store_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  group('FakeStoreService', () {
    late FakeStoreService service;
    late MockClient mockClient;

    setUp(() {
      mockClient = MockClient();
      service = FakeStoreService(client: mockClient);
    });

    group('getProducts', () {
      test(
        'debe retornar lista de productos cuando la respuesta es exitosa',
        () async {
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

          final result = await service.getProducts();

          expect(result.isRight(), isTrue);
          result.fold((error) => fail('No debería retornar error'), (products) {
            expect(products.length, 1);
            expect(products[0].id, 1);
            expect(products[0].title, 'Test Product');
          });
        },
      );

      test('debe retornar NetworkError cuando hay error de conexión', () async {
        when(
          mockClient.get(any),
        ).thenThrow(http.ClientException('Connection failed'));

        final result = await service.getProducts();

        expect(result.isLeft(), isTrue);
        result.fold((error) {
          expect(error, isA<ApiError>());
          expect(error.toString(), contains('Error de conexión'));
        }, (_) => fail('Debería retornar error'));
      });

      test(
        'debe retornar ServerError cuando el status code no es 200',
        () async {
          when(
            mockClient.get(any),
          ).thenAnswer((_) async => http.Response('Not Found', 404));

          final result = await service.getProducts();

          expect(result.isLeft(), isTrue);
          result.fold((error) {
            expect(error, isA<ApiError>());
            expect(error.toString(), contains('Error al obtener productos'));
          }, (_) => fail('Debería retornar error'));
        },
      );

      test('debe retornar ParsingError cuando el JSON es inválido', () async {
        when(
          mockClient.get(any),
        ).thenAnswer((_) async => http.Response('invalid json', 200));

        final result = await service.getProducts();

        expect(result.isLeft(), isTrue);
        result.fold((error) {
          expect(error, isA<ApiError>());
          expect(error.toString(), contains('Error al parsear'));
        }, (_) => fail('Debería retornar error'));
      });
    });

    group('getCategories', () {
      test(
        'debe retornar lista de categorías cuando la respuesta es exitosa',
        () async {
          final jsonResponse = ['electronics', 'jewelery', 'men\'s clothing'];

          when(mockClient.get(any)).thenAnswer(
            (_) async => http.Response(jsonEncode(jsonResponse), 200),
          );

          final result = await service.getCategories();

          expect(result.isRight(), isTrue);
          result.fold((error) => fail('No debería retornar error'), (
            categories,
          ) {
            expect(categories.length, 3);
            expect(categories[0].name, 'electronics');
          });
        },
      );

      test('debe retornar error cuando hay problema de conexión', () async {
        when(
          mockClient.get(any),
        ).thenThrow(http.ClientException('Connection failed'));

        final result = await service.getCategories();

        expect(result.isLeft(), isTrue);
        result.fold((error) {
          expect(error, isA<ApiError>());
          expect(error.toString(), contains('Error de conexión'));
        }, (_) => fail('Debería retornar error'));
      });
    });

    group('getUsers', () {
      test(
        'debe retornar lista de usuarios cuando la respuesta es exitosa',
        () async {
          final jsonResponse = [
            {
              'id': 1,
              'email': 'test@example.com',
              'username': 'testuser',
              'name': {'firstname': 'John', 'lastname': 'Doe'},
              'address': {
                'geolocation': {'lat': '40.7128', 'long': '-74.0060'},
                'city': 'New York',
                'street': 'Main St',
                'number': 123,
                'zipcode': '10001',
              },
              'phone': '123-456-7890',
            },
          ];

          when(mockClient.get(any)).thenAnswer(
            (_) async => http.Response(jsonEncode(jsonResponse), 200),
          );

          final result = await service.getUsers();

          expect(result.isRight(), isTrue);
          result.fold((error) => fail('No debería retornar error'), (users) {
            expect(users.length, 1);
            expect(users[0].id, 1);
            expect(users[0].email, 'test@example.com');
          });
        },
      );

      test('debe retornar error cuando hay problema de conexión', () async {
        when(
          mockClient.get(any),
        ).thenThrow(http.ClientException('Connection failed'));

        final result = await service.getUsers();

        expect(result.isLeft(), isTrue);
        result.fold((error) {
          expect(error, isA<ApiError>());
          expect(error.toString(), contains('Error de conexión'));
        }, (_) => fail('Debería retornar error'));
      });
    });
  });
}
