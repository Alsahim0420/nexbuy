import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/product/get_featured_products.dart';
import 'package:nexbuy/domain/repositories/product_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'get_featured_products_test.mocks.dart';

@GenerateMocks([ProductRepository])
void main() {
  late GetFeaturedProducts useCase;
  late MockProductRepository mockRepository;

  setUp(() {
    mockRepository = MockProductRepository();
    useCase = GetFeaturedProducts(mockRepository);
  });

  const tLimit = 6;
  final tProducts = getTestProducts();

  test('debe retornar una lista de Product cuando es exitoso', () async {
    // arrange
    when(
      mockRepository.getFeaturedProducts(limit: tLimit),
    ).thenAnswer((_) async => Right(tProducts));

    // act
    final result = await useCase(GetFeaturedProductsParams(limit: tLimit));

    // assert
    expect(result, Right(tProducts));
    verify(mockRepository.getFeaturedProducts(limit: tLimit));
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () async {
    // arrange
    const tFailure = ServerFailure('Error al obtener productos destacados');
    when(
      mockRepository.getFeaturedProducts(limit: tLimit),
    ).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(GetFeaturedProductsParams(limit: tLimit));

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.getFeaturedProducts(limit: tLimit));
    verifyNoMoreInteractions(mockRepository);
  });
}
