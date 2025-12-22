import '../../domain/entities/cart_item.dart';

abstract class CartLocalDataSource {
  List<CartItem> getCartItems();
  void addToCart(CartItem item);
  void updateQuantity(int productId, int quantity);
  void removeFromCart(int productId);
  void clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final List<CartItem> _cartItems = [];

  @override
  List<CartItem> getCartItems() {
    return List.unmodifiable(_cartItems);
  }

  @override
  void addToCart(CartItem item) {
    final existingIndex = _cartItems.indexWhere(
      (cartItem) => cartItem.product.id == item.product.id,
    );

    if (existingIndex >= 0) {
      _cartItems[existingIndex] = CartItem(
        product: item.product,
        quantity: _cartItems[existingIndex].quantity + item.quantity,
      );
    } else {
      _cartItems.add(item);
    }
  }

  @override
  void updateQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final index = _cartItems.indexWhere(
      (item) => item.product.id == productId,
    );
    if (index >= 0) {
      _cartItems[index] = CartItem(
        product: _cartItems[index].product,
        quantity: quantity,
      );
    }
  }

  @override
  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
  }

  @override
  void clearCart() {
    _cartItems.clear();
  }
}

