import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/product/get_product_by_id.dart';
import 'package:nexbuy/domain/repositories/product_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'get_product_by_id_test.mocks.dart';

@GenerateMocks([ProductRepository])
void main() {
  late GetProductById useCase;
  late MockProductRepository mockRepository;

  setUp(() {
    mockRepository = MockProductRepository();
    useCase = GetProductById(mockRepository);
  });

  const tProductId = 1;
  final tProduct = getTestProduct();

  test('debe retornar un Product cuando es exitoso', () async {
    // arrange
    when(
      mockRepository.getProductById(tProductId),
    ).thenAnswer((_) async => Right(tProduct));

    // act
    final result = await useCase(GetProductByIdParams(tProductId));

    // assert
    expect(result, Right(tProduct));
    verify(mockRepository.getProductById(tProductId));
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () async {
    // arrange
    const tFailure = ServerFailure('Producto no encontrado');
    when(
      mockRepository.getProductById(tProductId),
    ).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(GetProductByIdParams(tProductId));

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.getProductById(tProductId));
    verifyNoMoreInteractions(mockRepository);
  });
}
