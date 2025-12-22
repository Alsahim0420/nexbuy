import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/data/repositories/product_repository_impl.dart';
import 'package:nexbuy/data/datasources/product_remote_data_source.dart';
import 'package:nexbuy/core/error/failures.dart';
import 'package:nexbuy/data/models/product_model.dart';
import '../../helpers/test_helpers.dart';

import 'product_repository_impl_test.mocks.dart';

@GenerateMocks([ProductRemoteDataSource])
void main() {
  late ProductRepositoryImpl repository;
  late MockProductRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockProductRemoteDataSource();
    repository = ProductRepositoryImpl(remoteDataSource: mockRemoteDataSource);
  });

  group('getAllProducts', () {
    final tProducts = getTestProducts();
    final tProductModels = tProducts.map((p) => p as ProductModel).toList();

    test('debe retornar una lista de Product cuando es exitoso', () async {
      // arrange
      when(mockRemoteDataSource.getAllProducts())
          .thenAnswer((_) async => tProductModels);

      // act
      final result = await repository.getAllProducts();

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (products) => expect(products, equals(tProducts)),
      );
      verify(mockRemoteDataSource.getAllProducts()).called(1);
    });

    test('debe retornar ServerFailure cuando ocurre un error', () async {
      // arrange
      when(mockRemoteDataSource.getAllProducts())
          .thenThrow(Exception('Error'));

      // act
      final result = await repository.getAllProducts();

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('getProductById', () {
    const tProductId = 1;
    final tProduct = getTestProduct();
    final tProductModel = tProduct as ProductModel;

    test('debe retornar un Product cuando es exitoso', () async {
      // arrange
      when(mockRemoteDataSource.getProductById(tProductId))
          .thenAnswer((_) async => tProductModel);

      // act
      final result = await repository.getProductById(tProductId);

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (product) => expect(product, equals(tProduct)),
      );
      verify(mockRemoteDataSource.getProductById(tProductId)).called(1);
    });

    test('debe retornar ServerFailure cuando ocurre un error', () async {
      // arrange
      when(mockRemoteDataSource.getProductById(tProductId))
          .thenThrow(Exception('Error'));

      // act
      final result = await repository.getProductById(tProductId);

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('getCategories', () {
    final tCategories = getTestCategories();

    test('debe retornar una lista de categorías cuando es exitoso', () async {
      // arrange
      when(mockRemoteDataSource.getCategories())
          .thenAnswer((_) async => tCategories);

      // act
      final result = await repository.getCategories();

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (categories) => expect(categories, equals(tCategories)),
      );
      verify(mockRemoteDataSource.getCategories()).called(1);
    });

    test('debe retornar ServerFailure cuando ocurre un error', () async {
      // arrange
      when(mockRemoteDataSource.getCategories())
          .thenThrow(Exception('Error'));

      // act
      final result = await repository.getCategories();

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('getProductsByCategory', () {
    const tCategory = 'electronics';
    final tProducts = getTestProducts();
    final tProductModels = tProducts.map((p) => p as ProductModel).toList();

    test('debe retornar una lista de Product cuando es exitoso', () async {
      // arrange
      when(mockRemoteDataSource.getProductsByCategory(tCategory))
          .thenAnswer((_) async => tProductModels);

      // act
      final result = await repository.getProductsByCategory(tCategory);

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (products) => expect(products, equals(tProducts)),
      );
      verify(mockRemoteDataSource.getProductsByCategory(tCategory)).called(1);
    });

    test('debe retornar ServerFailure cuando ocurre un error', () async {
      // arrange
      when(mockRemoteDataSource.getProductsByCategory(tCategory))
          .thenThrow(Exception('Error'));

      // act
      final result = await repository.getProductsByCategory(tCategory);

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('searchProducts', () {
    const tQuery = 'test';
    final tProducts = getTestProducts();
    final tProductModels = tProducts.map((p) => p as ProductModel).toList();

    test('debe retornar una lista de Product filtrados cuando es exitoso', () async {
      // arrange
      when(mockRemoteDataSource.getAllProducts())
          .thenAnswer((_) async => tProductModels);

      // act
      final result = await repository.searchProducts(tQuery);

      // assert
      expect(result.isRight(), true);
      verify(mockRemoteDataSource.getAllProducts()).called(1);
    });

    test('debe retornar ServerFailure cuando ocurre un error', () async {
      // arrange
      when(mockRemoteDataSource.getAllProducts())
          .thenThrow(Exception('Error'));

      // act
      final result = await repository.searchProducts(tQuery);

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('getFeaturedProducts', () {
    final tProducts = getTestProducts();
    final tProductModels = tProducts.map((p) => p as ProductModel).toList();

    test('debe retornar una lista de Product ordenados por rating cuando es exitoso', () async {
      // arrange
      when(mockRemoteDataSource.getAllProducts())
          .thenAnswer((_) async => tProductModels);

      // act
      final result = await repository.getFeaturedProducts(limit: 6);

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (products) {
          expect(products.length, lessThanOrEqualTo(6));
          // Verificar que están ordenados por rating descendente
          for (int i = 0; i < products.length - 1; i++) {
            expect(
              products[i].rating.rate,
              greaterThanOrEqualTo(products[i + 1].rating.rate),
            );
          }
        },
      );
      verify(mockRemoteDataSource.getAllProducts()).called(1);
    });

    test('debe retornar ServerFailure cuando ocurre un error', () async {
      // arrange
      when(mockRemoteDataSource.getAllProducts())
          .thenThrow(Exception('Error'));

      // act
      final result = await repository.getFeaturedProducts(limit: 6);

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });
}

