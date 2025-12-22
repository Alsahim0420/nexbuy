import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/product/get_products_by_category.dart';
import 'package:nexbuy/domain/repositories/product_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'get_products_by_category_test.mocks.dart';

@GenerateMocks([ProductRepository])
void main() {
  late GetProductsByCategory useCase;
  late MockProductRepository mockRepository;

  setUp(() {
    mockRepository = MockProductRepository();
    useCase = GetProductsByCategory(mockRepository);
  });

  const tCategory = 'electronics';
  final tProducts = getTestProducts()
      .where((p) => p.category == tCategory)
      .toList();

  test('debe retornar una lista de Product cuando es exitoso', () async {
    // arrange
    when(
      mockRepository.getProductsByCategory(tCategory),
    ).thenAnswer((_) async => Right(tProducts));

    // act
    final result = await useCase(GetProductsByCategoryParams(tCategory));

    // assert
    expect(result, Right(tProducts));
    verify(mockRepository.getProductsByCategory(tCategory));
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () async {
    // arrange
    const tFailure = ServerFailure('Error al obtener productos por categoría');
    when(
      mockRepository.getProductsByCategory(tCategory),
    ).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(GetProductsByCategoryParams(tCategory));

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.getProductsByCategory(tCategory));
    verifyNoMoreInteractions(mockRepository);
  });
}
