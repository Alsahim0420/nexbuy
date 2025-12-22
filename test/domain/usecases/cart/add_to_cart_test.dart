import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/cart/add_to_cart.dart';
import 'package:nexbuy/domain/repositories/cart_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'add_to_cart_test.mocks.dart';

@GenerateMocks([CartRepository])
void main() {
  late AddToCart useCase;
  late MockCartRepository mockRepository;

  setUp(() {
    mockRepository = MockCartRepository();
    useCase = AddToCart(mockRepository);
  });

  final tCartItem = getTestCartItem();

  test('debe retornar void cuando se agrega al carrito exitosamente', () {
    // arrange
    when(mockRepository.addToCart(tCartItem)).thenReturn(const Right(null));

    // act
    final result = useCase(AddToCartParams(tCartItem));

    // assert
    expect(result, const Right(null));
    verify(mockRepository.addToCart(tCartItem));
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando falla', () {
    // arrange
    const tFailure = CacheFailure('Error al agregar al carrito');
    when(mockRepository.addToCart(tCartItem)).thenReturn(const Left(tFailure));

    // act
    final result = useCase(AddToCartParams(tCartItem));

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.addToCart(tCartItem));
    verifyNoMoreInteractions(mockRepository);
  });
}
