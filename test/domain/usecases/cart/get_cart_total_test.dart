import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/cart/get_cart_total.dart';
import 'package:nexbuy/domain/repositories/cart_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import 'package:nexbuy/core/usecase/usecase.dart';

import 'get_cart_total_test.mocks.dart';

@GenerateMocks([CartRepository])
void main() {
  late GetCartTotal useCase;
  late MockCartRepository mockRepository;

  setUp(() {
    mockRepository = MockCartRepository();
    useCase = GetCartTotal(mockRepository);
  });

  const tTotal = 100.0;

  test('debe retornar el total del carrito cuando es exitoso', () {
    // arrange
    when(mockRepository.getTotal())
        .thenReturn(const Right(tTotal));

    // act
    final result = useCase(const NoParams());

    // assert
    expect(result, const Right(tTotal));
    verify(mockRepository.getTotal());
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () {
    // arrange
    const tFailure = CacheFailure('Error al obtener total');
    when(mockRepository.getTotal())
        .thenReturn(const Left(tFailure));

    // act
    final result = useCase(const NoParams());

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.getTotal());
    verifyNoMoreInteractions(mockRepository);
  });
}

