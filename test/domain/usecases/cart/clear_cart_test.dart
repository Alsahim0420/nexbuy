import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/cart/clear_cart.dart';
import 'package:nexbuy/domain/repositories/cart_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import 'package:nexbuy/core/usecase/usecase.dart';

import 'clear_cart_test.mocks.dart';

@GenerateMocks([CartRepository])
void main() {
  late ClearCart useCase;
  late MockCartRepository mockRepository;

  setUp(() {
    mockRepository = MockCartRepository();
    useCase = ClearCart(mockRepository);
  });

  test('debe retornar void cuando se limpia el carrito exitosamente', () {
    // arrange
    when(mockRepository.clearCart())
        .thenReturn(const Right(null));

    // act
    final result = useCase(const NoParams());

    // assert
    expect(result, const Right(null));
    verify(mockRepository.clearCart());
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () {
    // arrange
    const tFailure = CacheFailure('Error al limpiar el carrito');
    when(mockRepository.clearCart())
        .thenReturn(const Left(tFailure));

    // act
    final result = useCase(const NoParams());

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.clearCart());
    verifyNoMoreInteractions(mockRepository);
  });
}

