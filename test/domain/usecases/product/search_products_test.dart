import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/product/search_products.dart';
import 'package:nexbuy/domain/repositories/product_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'search_products_test.mocks.dart';

@GenerateMocks([ProductRepository])
void main() {
  late SearchProducts useCase;
  late MockProductRepository mockRepository;

  setUp(() {
    mockRepository = MockProductRepository();
    useCase = SearchProducts(mockRepository);
  });

  const tQuery = 'test';
  final tProducts = getTestProducts();

  test('debe retornar una lista de Product cuando es exitoso', () async {
    // arrange
    when(
      mockRepository.searchProducts(tQuery),
    ).thenAnswer((_) async => Right(tProducts));

    // act
    final result = await useCase(SearchProductsParams(tQuery));

    // assert
    expect(result, Right(tProducts));
    verify(mockRepository.searchProducts(tQuery));
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () async {
    // arrange
    const tFailure = ServerFailure('Error al buscar productos');
    when(
      mockRepository.searchProducts(tQuery),
    ).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(SearchProductsParams(tQuery));

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.searchProducts(tQuery));
    verifyNoMoreInteractions(mockRepository);
  });
}
