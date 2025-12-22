import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/cart/get_cart_items.dart';
import 'package:nexbuy/domain/repositories/cart_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import 'package:nexbuy/core/usecase/usecase.dart';
import '../../../helpers/test_helpers.dart';

import 'get_cart_items_test.mocks.dart';

@GenerateMocks([CartRepository])
void main() {
  late GetCartItems useCase;
  late MockCartRepository mockRepository;

  setUp(() {
    mockRepository = MockCartRepository();
    useCase = GetCartItems(mockRepository);
  });

  final tCartItems = getTestCartItems();

  test('debe retornar una lista de CartItem cuando es exitoso', () {
    // arrange
    when(mockRepository.getCartItems()).thenReturn(Right(tCartItems));

    // act
    final result = useCase(const NoParams());

    // assert
    expect(result, Right(tCartItems));
    verify(mockRepository.getCartItems());
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () {
    // arrange
    const tFailure = CacheFailure('Error al obtener items del carrito');
    when(mockRepository.getCartItems()).thenReturn(const Left(tFailure));

    // act
    final result = useCase(const NoParams());

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.getCartItems());
    verifyNoMoreInteractions(mockRepository);
  });
}
