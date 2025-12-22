import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/cart/add_to_cart.dart' as add_to_cart;
import '../../../domain/usecases/cart/update_cart_item.dart' as update_cart_item;
import '../../../domain/usecases/cart/remove_from_cart.dart' as remove_from_cart;
import '../../../domain/usecases/cart/get_cart_items.dart';
import '../../../domain/usecases/cart/get_cart_total.dart';
import '../../../domain/usecases/cart/clear_cart.dart' as clear_cart;
import '../../../domain/entities/cart_item.dart';
import '../../../core/usecase/usecase.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final add_to_cart.AddToCart addToCart;
  final update_cart_item.UpdateCartItem updateCartItem;
  final remove_from_cart.RemoveFromCart removeFromCart;
  final GetCartItems getCartItems;
  final GetCartTotal getCartTotal;
  final clear_cart.ClearCart clearCart;

  CartBloc({
    required this.addToCart,
    required this.updateCartItem,
    required this.removeFromCart,
    required this.getCartItems,
    required this.getCartTotal,
    required this.clearCart,
  }) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<UpdateCartItem>(_onUpdateCartItem);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<ClearCart>(_onClearCart);
  }

  void _onLoadCart(
    LoadCart event,
    Emitter<CartState> emit,
  ) {
    _emitCartState(emit);
  }

  void _onAddToCart(
    AddToCart event,
    Emitter<CartState> emit,
  ) {
    final result = addToCart(add_to_cart.AddToCartParams(
      CartItem(
        product: event.product,
        quantity: event.quantity,
      ),
    ));
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (_) => _emitCartState(emit),
    );
  }

  void _onUpdateCartItem(
    UpdateCartItem event,
    Emitter<CartState> emit,
  ) {
    final result = updateCartItem(update_cart_item.UpdateCartItemParams(
      productId: event.productId,
      quantity: event.quantity,
    ));
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (_) => _emitCartState(emit),
    );
  }

  void _onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) {
    final result = removeFromCart(remove_from_cart.RemoveFromCartParams(event.productId));
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (_) => _emitCartState(emit),
    );
  }

  void _onClearCart(
    ClearCart event,
    Emitter<CartState> emit,
  ) {
    final result = clearCart(const NoParams());
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (_) => _emitCartState(emit),
    );
  }

  void _emitCartState(Emitter<CartState> emit) {
    final itemsResult = getCartItems(const NoParams());
    final totalResult = getCartTotal(const NoParams());

    itemsResult.fold(
      (failure) => emit(CartError(failure.message)),
      (items) {
        totalResult.fold(
          (failure) => emit(CartError(failure.message)),
          (total) {
            final itemCount = items.fold(0, (sum, item) => sum + item.quantity);
            emit(CartLoaded(
              items: items,
              itemCount: itemCount,
              total: total,
            ));
          },
        );
      },
    );
  }
}

