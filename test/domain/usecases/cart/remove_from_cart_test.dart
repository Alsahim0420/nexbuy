import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/cart/remove_from_cart.dart';
import 'package:nexbuy/domain/repositories/cart_repository.dart';
import 'package:nexbuy/core/error/failures.dart';

import 'remove_from_cart_test.mocks.dart';

@GenerateMocks([CartRepository])
void main() {
  late RemoveFromCart useCase;
  late MockCartRepository mockRepository;

  setUp(() {
    mockRepository = MockCartRepository();
    useCase = RemoveFromCart(mockRepository);
  });

  const tProductId = 1;

  test('debe retornar void cuando se elimina exitosamente', () {
    // arrange
    when(mockRepository.removeFromCart(tProductId))
        .thenReturn(const Right(null));

    // act
    final result = useCase(RemoveFromCartParams(tProductId));

    // assert
    expect(result, const Right(null));
    verify(mockRepository.removeFromCart(tProductId));
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () {
    // arrange
    const tFailure = CacheFailure('Error al eliminar del carrito');
    when(mockRepository.removeFromCart(tProductId))
        .thenReturn(const Left(tFailure));

    // act
    final result = useCase(RemoveFromCartParams(tProductId));

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.removeFromCart(tProductId));
    verifyNoMoreInteractions(mockRepository);
  });
}

