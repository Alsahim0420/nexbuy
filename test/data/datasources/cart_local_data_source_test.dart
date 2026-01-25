import 'package:test/test.dart';
import 'package:nexbuy/data/datasources/cart_local_data_source.dart';
import '../../helpers/test_helpers.dart';

void main() {
  group('CartLocalDataSourceImpl', () {
    late CartLocalDataSourceImpl dataSource;

    setUp(() {
      dataSource = CartLocalDataSourceImpl();
    });

    test('getCartItems debe retornar lista vacía inicialmente', () {
      final items = dataSource.getCartItems();
      expect(items, isEmpty);
    });

    test('addToCart debe agregar un item al carrito', () {
      final cartItem = getTestCartItem();

      dataSource.addToCart(cartItem);
      final items = dataSource.getCartItems();

      expect(items.length, 1);
      expect(items[0].product.id, cartItem.product.id);
      expect(items[0].quantity, cartItem.quantity);
    });

    test('addToCart debe incrementar cantidad si el producto ya existe', () {
      final cartItem = getTestCartItem();

      dataSource.addToCart(cartItem);
      dataSource.addToCart(cartItem);
      final items = dataSource.getCartItems();

      expect(items.length, 1);
      expect(items[0].quantity, cartItem.quantity * 2);
    });

    test('updateQuantity debe actualizar la cantidad de un item', () {
      final cartItem = getTestCartItem();
      dataSource.addToCart(cartItem);

      dataSource.updateQuantity(cartItem.product.id, 5);
      final items = dataSource.getCartItems();

      expect(items[0].quantity, 5);
    });

    test('updateQuantity debe eliminar item si cantidad es 0', () {
      final cartItem = getTestCartItem();
      dataSource.addToCart(cartItem);

      dataSource.updateQuantity(cartItem.product.id, 0);
      final items = dataSource.getCartItems();

      expect(items, isEmpty);
    });

    test('removeFromCart debe eliminar un item del carrito', () {
      final cartItem = getTestCartItem();
      dataSource.addToCart(cartItem);

      dataSource.removeFromCart(cartItem.product.id);
      final items = dataSource.getCartItems();

      expect(items, isEmpty);
    });

    test('clearCart debe eliminar todos los items', () {
      final cartItems = getTestCartItems();
      for (final item in cartItems) {
        dataSource.addToCart(item);
      }

      dataSource.clearCart();
      final items = dataSource.getCartItems();

      expect(items, isEmpty);
    });

    test('getCartItems debe retornar lista inmutable', () {
      final cartItem = getTestCartItem();
      dataSource.addToCart(cartItem);

      final items = dataSource.getCartItems();

      expect(() => items.add(cartItem), throwsA(isA<UnsupportedError>()));
    });
  });
}
