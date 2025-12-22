import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/product/get_all_products.dart';
import 'package:nexbuy/domain/repositories/product_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import 'package:nexbuy/core/usecase/usecase.dart';
import '../../../helpers/test_helpers.dart';

import 'get_all_products_test.mocks.dart';

@GenerateMocks([ProductRepository])
void main() {
  late GetAllProducts useCase;
  late MockProductRepository mockRepository;

  setUp(() {
    mockRepository = MockProductRepository();
    useCase = GetAllProducts(mockRepository);
  });

  final tProducts = getTestProducts();

  test('debe retornar una lista de Product cuando es exitoso', () async {
    // arrange
    when(
      mockRepository.getAllProducts(),
    ).thenAnswer((_) async => Right(tProducts));

    // act
    final result = await useCase(const NoParams());

    // assert
    expect(result, Right(tProducts));
    verify(mockRepository.getAllProducts());
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () async {
    // arrange
    const tFailure = ServerFailure('Error al obtener productos');
    when(
      mockRepository.getAllProducts(),
    ).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(const NoParams());

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.getAllProducts());
    verifyNoMoreInteractions(mockRepository);
  });
}
