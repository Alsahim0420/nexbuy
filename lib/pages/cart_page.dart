import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../presentation/bloc/cart/cart_bloc.dart';
import '../presentation/bloc/cart/cart_event.dart';
import '../presentation/bloc/cart/cart_state.dart';
import '../presentation/bloc/auth/auth_bloc.dart';
import '../presentation/bloc/auth/auth_state.dart';
import '../widgets/cart_item_widget.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final isAuthenticated = authState is Authenticated;

        if (!isAuthenticated) {
          return Scaffold(
            appBar: AppBar(title: const Text('Carrito')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Debes iniciar sesión',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Inicia sesión para ver tu carrito de compras',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.login),
                    label: const Text('Iniciar Sesión'),
                    onPressed: () => context.go('/login'),
                  ),
                ],
              ),
            ),
          );
        }

        return BlocBuilder<CartBloc, CartState>(
          builder: (context, cartState) {
            if (cartState is CartLoaded) {
              return Scaffold(
                appBar: AppBar(
                  title: const Text('Carrito de Compras'),
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => context.go('/home'),
                  ),
                  actions: [
                    if (cartState.items.isNotEmpty)
                      TextButton(
                        onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('Limpiar carrito'),
                                  content: const Text(
                                    '¿Estás seguro de eliminar todos los productos?',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Cancelar'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        context.read<CartBloc>().add(
                                          const ClearCart(),
                                        );
                                        Navigator.pop(context);
                                      },
                                      child: const Text('Limpiar'),
                                    ),
                                  ],
                                ),
                              );
                            },
                        child: const Text('Limpiar'),
                      ),
                  ],
                ),
                body: LayoutBuilder(
                      builder: (context, constraints) {
                        final isDesktop = constraints.maxWidth > 1200;
                        final padding = isDesktop ? 32.0 : 16.0;

                        if (cartState.items.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.shopping_cart_outlined,
                                  size: 64,
                                  color: Colors.grey,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Tu carrito está vacío',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Agrega productos para comenzar a comprar',
                                  style: TextStyle(fontSize: 16),
                                ),
                                const SizedBox(height: 24),
                                ElevatedButton.icon(
                                  icon: const Icon(Icons.shopping_bag),
                                  label: const Text('Explorar Productos'),
                                  onPressed: () => context.go('/catalog'),
                                ),
                              ],
                            ),
                          );
                        }

                        return SingleChildScrollView(
                          padding: EdgeInsets.all(padding),
                          child: isDesktop
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: _buildItemsList(cartState),
                                    ),
                                    const SizedBox(width: 24),
                                    SizedBox(
                                      width: 400,
                                      child: _buildSummary(cartState, context),
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    _buildItemsList(cartState),
                                    const SizedBox(height: 24),
                                    _buildSummary(cartState, context),
                                  ],
                                ),
                        );
                      },
                    ),
              );
            } else if (cartState is CartError) {
              return Scaffold(
                appBar: AppBar(title: const Text('Carrito')),
                body: Center(
                  child: Card(
                    color: Colors.red[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Error',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            cartState.message,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            } else {
              return Scaffold(
                appBar: AppBar(title: const Text('Carrito')),
                body: const Center(child: CircularProgressIndicator()),
              );
            }
          },
        );
      },
    );
  }

  Widget _buildItemsList(CartLoaded cartState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Productos (${cartState.itemCount})',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ...cartState.items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: CartItemWidget(item: item),
          ),
        ),
      ],
    );
  }

  Widget _buildSummary(CartLoaded cartState, BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Resumen del Pedido',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Subtotal', style: TextStyle(fontSize: 16)),
                Text(
                  '\$${cartState.total.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total de productos', style: TextStyle(fontSize: 16)),
                Text(
                  '${cartState.itemCount}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '\$${cartState.total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.payment),
              label: const Text('Proceder al Pago'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Funcionalidad de pago no implementada en este prototipo',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.arrow_back),
              label: const Text('Seguir Comprando'),
              onPressed: () => context.go('/catalog'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
