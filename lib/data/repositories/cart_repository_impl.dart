import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../core/error/failures.dart';
import '../datasources/cart_local_data_source.dart';
import 'package:dartz/dartz.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Either<Failure, List<CartItem>> getCartItems() {
    try {
      final items = localDataSource.getCartItems();
      return Right(items);
    } catch (e) {
      return Left(CacheFailure('Error al obtener items del carrito: $e'));
    }
  }

  @override
  Either<Failure, void> addToCart(CartItem item) {
    try {
      localDataSource.addToCart(item);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Error al agregar al carrito: $e'));
    }
  }

  @override
  Either<Failure, void> updateQuantity(int productId, int quantity) {
    try {
      localDataSource.updateQuantity(productId, quantity);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Error al actualizar cantidad: $e'));
    }
  }

  @override
  Either<Failure, void> removeFromCart(int productId) {
    try {
      localDataSource.removeFromCart(productId);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Error al eliminar del carrito: $e'));
    }
  }

  @override
  Either<Failure, void> clearCart() {
    try {
      localDataSource.clearCart();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Error al limpiar el carrito: $e'));
    }
  }

  @override
  Either<Failure, int> getItemCount() {
    try {
      final items = localDataSource.getCartItems();
      final count = items.fold(0, (sum, item) => sum + item.quantity);
      return Right(count);
    } catch (e) {
      return Left(CacheFailure('Error al obtener cantidad: $e'));
    }
  }

  @override
  Either<Failure, double> getTotal() {
    try {
      final items = localDataSource.getCartItems();
      final total = items.fold(0.0, (sum, item) => sum + item.total);
      return Right(total);
    } catch (e) {
      return Left(CacheFailure('Error al obtener total: $e'));
    }
  }
}

