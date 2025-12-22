import '../entities/cart_item.dart';
import '../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class CartRepository {
  Either<Failure, List<CartItem>> getCartItems();
  Either<Failure, void> addToCart(CartItem item);
  Either<Failure, void> updateQuantity(int productId, int quantity);
  Either<Failure, void> removeFromCart(int productId);
  Either<Failure, void> clearCart();
  Either<Failure, int> getItemCount();
  Either<Failure, double> getTotal();
}

