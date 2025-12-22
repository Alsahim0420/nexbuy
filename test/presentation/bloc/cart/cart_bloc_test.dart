import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_bloc.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_event.dart';
import 'package:nexbuy/presentation/bloc/cart/cart_state.dart';
import 'package:nexbuy/domain/entities/cart_item.dart';
import 'package:nexbuy/domain/usecases/cart/add_to_cart.dart' as add_to_cart;
import 'package:nexbuy/domain/usecases/cart/update_cart_item.dart' as update_cart_item;
import 'package:nexbuy/domain/usecases/cart/remove_from_cart.dart' as remove_from_cart;
import 'package:nexbuy/domain/usecases/cart/get_cart_items.dart';
import 'package:nexbuy/domain/usecases/cart/get_cart_total.dart';
import 'package:nexbuy/domain/usecases/cart/clear_cart.dart' as clear_cart;
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'cart_bloc_test.mocks.dart';

@GenerateMocks([
  add_to_cart.AddToCart,
  update_cart_item.UpdateCartItem,
  remove_from_cart.RemoveFromCart,
  GetCartItems,
  GetCartTotal,
  clear_cart.ClearCart,
])
void main() {
  late CartBloc cartBloc;
  late MockAddToCart mockAddToCart;
  late MockUpdateCartItem mockUpdateCartItem;
  late MockRemoveFromCart mockRemoveFromCart;
  late MockGetCartItems mockGetCartItems;
  late MockGetCartTotal mockGetCartTotal;
  late MockClearCart mockClearCart;

  setUp(() {
    mockAddToCart = MockAddToCart();
    mockUpdateCartItem = MockUpdateCartItem();
    mockRemoveFromCart = MockRemoveFromCart();
    mockGetCartItems = MockGetCartItems();
    mockGetCartTotal = MockGetCartTotal();
    mockClearCart = MockClearCart();
    cartBloc = CartBloc(
      addToCart: mockAddToCart,
      updateCartItem: mockUpdateCartItem,
      removeFromCart: mockRemoveFromCart,
      getCartItems: mockGetCartItems,
      getCartTotal: mockGetCartTotal,
      clearCart: mockClearCart,
    );
  });

  tearDown(() {
    cartBloc.close();
  });

  test('el estado inicial debe ser CartInitial', () {
    expect(cartBloc.state, equals(CartInitial()));
  });

  group('LoadCart', () {
    final tCartItems = getTestCartItems();
    const tTotal = 140.0; // 10*1 + 20*2 + 30*3 = 10 + 40 + 90 = 140
    const tItemCount = 6; // 1 + 2 + 3 = 6

    blocTest<CartBloc, CartState>(
      'debe emitir CartLoaded cuando es exitoso',
      build: () {
        when(mockGetCartItems(any))
            .thenReturn(Right(tCartItems));
        when(mockGetCartTotal(any))
            .thenReturn(const Right(tTotal));
        return cartBloc;
      },
      act: (bloc) => bloc.add(const LoadCart()),
      expect: () => [
        CartLoaded(
          items: tCartItems,
          itemCount: tItemCount,
          total: tTotal,
        ),
      ],
    );

    blocTest<CartBloc, CartState>(
      'debe emitir CartError cuando falla al obtener items',
      build: () {
        when(mockGetCartItems(any))
            .thenReturn(const Left(CacheFailure('Error')));
        // Mockear getCartTotal aunque no se use, porque se evalúa antes del fold
        when(mockGetCartTotal(any))
            .thenReturn(const Right(0.0));
        return cartBloc;
      },
      act: (bloc) => bloc.add(const LoadCart()),
      expect: () => [
        const CartError('Error'),
      ],
    );
  });

  group('AddToCart', () {
    final tProduct = getTestProduct();
    final tCartItems = getTestCartItems();
    const tTotal = 140.0;
    const tItemCount = 6;

    blocTest<CartBloc, CartState>(
      'debe emitir CartLoaded cuando se agrega exitosamente',
      build: () {
        when(mockAddToCart(any))
            .thenReturn(const Right(null));
        when(mockGetCartItems(any))
            .thenReturn(Right(tCartItems));
        when(mockGetCartTotal(any))
            .thenReturn(const Right(tTotal));
        return cartBloc;
      },
      act: (bloc) => bloc.add(AddToCart(
        product: tProduct,
        quantity: 1,
      )),
      expect: () => [
        CartLoaded(
          items: tCartItems,
          itemCount: tItemCount,
          total: tTotal,
        ),
      ],
    );

    blocTest<CartBloc, CartState>(
      'debe emitir CartError cuando falla',
      build: () {
        when(mockAddToCart(any))
            .thenReturn(const Left(CacheFailure('Error')));
        return cartBloc;
      },
      act: (bloc) => bloc.add(AddToCart(
        product: tProduct,
        quantity: 1,
      )),
      expect: () => [
        const CartError('Error'),
      ],
    );
  });

  group('UpdateCartItem', () {
    const tProductId = 1;
    const tQuantity = 5;
    final tCartItems = getTestCartItems();
    const tTotal = 140.0;
    const tItemCount = 6;

    blocTest<CartBloc, CartState>(
      'debe emitir CartLoaded cuando se actualiza exitosamente',
      build: () {
        when(mockUpdateCartItem(any))
            .thenReturn(const Right(null));
        when(mockGetCartItems(any))
            .thenReturn(Right(tCartItems));
        when(mockGetCartTotal(any))
            .thenReturn(const Right(tTotal));
        return cartBloc;
      },
      act: (bloc) => bloc.add(const UpdateCartItem(
        productId: tProductId,
        quantity: tQuantity,
      )),
      expect: () => [
        CartLoaded(
          items: tCartItems,
          itemCount: tItemCount,
          total: tTotal,
        ),
      ],
    );

    blocTest<CartBloc, CartState>(
      'debe emitir CartError cuando falla',
      build: () {
        when(mockUpdateCartItem(any))
            .thenReturn(const Left(CacheFailure('Error')));
        return cartBloc;
      },
      act: (bloc) => bloc.add(const UpdateCartItem(
        productId: tProductId,
        quantity: tQuantity,
      )),
      expect: () => [
        const CartError('Error'),
      ],
    );
  });

  group('RemoveFromCart', () {
    const tProductId = 1;
    final tCartItems = getTestCartItems();
    const tTotal = 140.0;
    const tItemCount = 6;

    blocTest<CartBloc, CartState>(
      'debe emitir CartLoaded cuando se elimina exitosamente',
      build: () {
        when(mockRemoveFromCart(any))
            .thenReturn(const Right(null));
        when(mockGetCartItems(any))
            .thenReturn(Right(tCartItems));
        when(mockGetCartTotal(any))
            .thenReturn(const Right(tTotal));
        return cartBloc;
      },
      act: (bloc) => bloc.add(RemoveFromCart(tProductId)),
      expect: () => [
        CartLoaded(
          items: tCartItems,
          itemCount: tItemCount,
          total: tTotal,
        ),
      ],
    );

    blocTest<CartBloc, CartState>(
      'debe emitir CartError cuando falla',
      build: () {
        when(mockRemoveFromCart(any))
            .thenReturn(const Left(CacheFailure('Error')));
        return cartBloc;
      },
      act: (bloc) => bloc.add(RemoveFromCart(tProductId)),
      expect: () => [
        const CartError('Error'),
      ],
    );
  });

  group('ClearCart', () {
    final tCartItems = <CartItem>[];
    const tTotal = 0.0;
    const tItemCount = 0;

    blocTest<CartBloc, CartState>(
      'debe emitir CartLoaded vacío cuando se limpia exitosamente',
      build: () {
        when(mockClearCart(any))
            .thenReturn(const Right(null));
        when(mockGetCartItems(any))
            .thenReturn(Right(tCartItems));
        when(mockGetCartTotal(any))
            .thenReturn(const Right(tTotal));
        return cartBloc;
      },
      act: (bloc) => bloc.add(const ClearCart()),
      expect: () => [
        CartLoaded(
          items: tCartItems,
          itemCount: tItemCount,
          total: tTotal,
        ),
      ],
    );

    blocTest<CartBloc, CartState>(
      'debe emitir CartError cuando falla',
      build: () {
        when(mockClearCart(any))
            .thenReturn(const Left(CacheFailure('Error')));
        return cartBloc;
      },
      act: (bloc) => bloc.add(const ClearCart()),
      expect: () => [
        const CartError('Error'),
      ],
    );
  });
}

