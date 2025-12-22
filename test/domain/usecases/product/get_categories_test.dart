import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/product/get_categories.dart';
import 'package:nexbuy/domain/repositories/product_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import 'package:nexbuy/core/usecase/usecase.dart';
import '../../../helpers/test_helpers.dart';

import 'get_categories_test.mocks.dart';

@GenerateMocks([ProductRepository])
void main() {
  late GetCategories useCase;
  late MockProductRepository mockRepository;

  setUp(() {
    mockRepository = MockProductRepository();
    useCase = GetCategories(mockRepository);
  });

  final tCategories = getTestCategories();

  test('debe retornar una lista de categorías cuando es exitoso', () async {
    // arrange
    when(mockRepository.getCategories())
        .thenAnswer((_) async => Right(tCategories));

    // act
    final result = await useCase(const NoParams());

    // assert
    expect(result, Right(tCategories));
    verify(mockRepository.getCategories());
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () async {
    // arrange
    const tFailure = ServerFailure('Error al obtener categorías');
    when(mockRepository.getCategories())
        .thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(const NoParams());

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.getCategories());
    verifyNoMoreInteractions(mockRepository);
  });
}

