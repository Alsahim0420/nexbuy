import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/cart/update_cart_item.dart';
import 'package:nexbuy/domain/repositories/cart_repository.dart';
import 'package:nexbuy/core/error/failures.dart';

import 'update_cart_item_test.mocks.dart';

@GenerateMocks([CartRepository])
void main() {
  late UpdateCartItem useCase;
  late MockCartRepository mockRepository;

  setUp(() {
    mockRepository = MockCartRepository();
    useCase = UpdateCartItem(mockRepository);
  });

  const tProductId = 1;
  const tQuantity = 5;

  test('debe retornar void cuando se actualiza exitosamente', () {
    // arrange
    when(mockRepository.updateQuantity(tProductId, tQuantity))
        .thenReturn(const Right(null));

    // act
    final result = useCase(UpdateCartItemParams(
      productId: tProductId,
      quantity: tQuantity,
    ));

    // assert
    expect(result, const Right(null));
    verify(mockRepository.updateQuantity(tProductId, tQuantity));
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () {
    // arrange
    const tFailure = CacheFailure('Error al actualizar cantidad');
    when(mockRepository.updateQuantity(tProductId, tQuantity))
        .thenReturn(const Left(tFailure));

    // act
    final result = useCase(UpdateCartItemParams(
      productId: tProductId,
      quantity: tQuantity,
    ));

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.updateQuantity(tProductId, tQuantity));
    verifyNoMoreInteractions(mockRepository);
  });
}

