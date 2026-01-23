import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/data/repositories/cart_repository_impl.dart';
import 'package:nexbuy/data/datasources/cart_local_data_source.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../helpers/test_helpers.dart';

import 'cart_repository_impl_test.mocks.dart';

@GenerateMocks([CartLocalDataSource])
void main() {
  late CartRepositoryImpl repository;
  late MockCartLocalDataSource mockLocalDataSource;

  setUp(() {
    mockLocalDataSource = MockCartLocalDataSource();
    repository = CartRepositoryImpl(localDataSource: mockLocalDataSource);
  });

  group('getCartItems', () {
    final tCartItems = getTestCartItems();

    test('debe retornar una lista de CartItem cuando es exitoso', () {
      // arrange
      when(mockLocalDataSource.getCartItems())
          .thenReturn(tCartItems);

      // act
      final result = repository.getCartItems();

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (items) => expect(items, equals(tCartItems)),
      );
      verify(mockLocalDataSource.getCartItems()).called(1);
    });

    test('debe retornar CacheFailure cuando ocurre un error', () {
      // arrange
      when(mockLocalDataSource.getCartItems())
          .thenThrow(Exception('Error'));

      // act
      final result = repository.getCartItems();

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<CacheFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('addToCart', () {
    final tCartItem = getTestCartItem();

    test('debe retornar void cuando se agrega exitosamente', () {
      // arrange
      when(mockLocalDataSource.addToCart(any))
          .thenReturn(null);

      // act
      final result = repository.addToCart(tCartItem);

      // assert
      expect(result.isRight(), true);
      verify(mockLocalDataSource.addToCart(tCartItem)).called(1);
    });

    test('debe retornar CacheFailure cuando ocurre un error', () {
      // arrange
      when(mockLocalDataSource.addToCart(any))
          .thenThrow(Exception('Error'));

      // act
      final result = repository.addToCart(tCartItem);

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<CacheFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('updateQuantity', () {
    const tProductId = 1;
    const tQuantity = 5;

    test('debe retornar void cuando se actualiza exitosamente', () {
      // arrange
      when(mockLocalDataSource.updateQuantity(any, any))
          .thenReturn(null);

      // act
      final result = repository.updateQuantity(tProductId, tQuantity);

      // assert
      expect(result.isRight(), true);
      verify(mockLocalDataSource.updateQuantity(tProductId, tQuantity)).called(1);
    });

    test('debe retornar CacheFailure cuando ocurre un error', () {
      // arrange
      when(mockLocalDataSource.updateQuantity(any, any))
          .thenThrow(Exception('Error'));

      // act
      final result = repository.updateQuantity(tProductId, tQuantity);

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<CacheFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('removeFromCart', () {
    const tProductId = 1;

    test('debe retornar void cuando se elimina exitosamente', () {
      // arrange
      when(mockLocalDataSource.removeFromCart(any))
          .thenReturn(null);

      // act
      final result = repository.removeFromCart(tProductId);

      // assert
      expect(result.isRight(), true);
      verify(mockLocalDataSource.removeFromCart(tProductId)).called(1);
    });

    test('debe retornar CacheFailure cuando ocurre un error', () {
      // arrange
      when(mockLocalDataSource.removeFromCart(any))
          .thenThrow(Exception('Error'));

      // act
      final result = repository.removeFromCart(tProductId);

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<CacheFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('clearCart', () {
    test('debe retornar void cuando se limpia exitosamente', () {
      // arrange
      when(mockLocalDataSource.clearCart())
          .thenReturn(null);

      // act
      final result = repository.clearCart();

      // assert
      expect(result.isRight(), true);
      verify(mockLocalDataSource.clearCart()).called(1);
    });

    test('debe retornar CacheFailure cuando ocurre un error', () {
      // arrange
      when(mockLocalDataSource.clearCart())
          .thenThrow(Exception('Error'));

      // act
      final result = repository.clearCart();

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<CacheFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('getItemCount', () {
    final tCartItems = getTestCartItems();
    const tExpectedCount = 6; // 1 + 2 + 3

    test('debe retornar el conteo correcto de items', () {
      // arrange
      when(mockLocalDataSource.getCartItems())
          .thenReturn(tCartItems);

      // act
      final result = repository.getItemCount();

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (count) => expect(count, equals(tExpectedCount)),
      );
    });
  });

  group('getTotal', () {
    final tCartItems = getTestCartItems();
    const tExpectedTotal = 140.0; // 10*1 + 20*2 + 30*3 = 140

    test('debe retornar el total correcto', () {
      // arrange
      when(mockLocalDataSource.getCartItems())
          .thenReturn(tCartItems);

      // act
      final result = repository.getTotal();

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (total) => expect(total, equals(tExpectedTotal)),
      );
    });
  });
}

