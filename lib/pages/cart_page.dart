import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pablito_ds/pablito_ds.dart';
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
            body: SafeArea(
              bottom: false,
              child: BaseLayout(
                header: AppHeader(title: 'Carrito'),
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
                      Heading(
                        text: 'Debes iniciar sesión',
                        level: HeadingLevel.h3,
                      ),
                      const SizedBox(height: 8),
                      BodyText(
                        text: 'Inicia sesión para ver tu carrito de compras',
                        size: BodyTextSize.medium,
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        label: 'Iniciar Sesión',
                        icon: Icons.login,
                        onPressed: () => context.go('/login'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        return BlocBuilder<CartBloc, CartState>(
          builder: (context, cartState) {
            if (cartState is CartLoaded) {
              return Scaffold(
                body: SafeArea(
                  bottom: false,
                  child: BaseLayout(
                    header: AppHeader(
                      title: 'Carrito de Compras',
                      leading: IconButton(
                        icon: Icon(Icons.arrow_back),
                        onPressed: () => context.go('/home'),
                      ),
                      actions: [
                        if (cartState.items.isNotEmpty)
                          TextButtonAtom(
                            label: 'Limpiar',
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
                                Heading(
                                  text: 'Tu carrito está vacío',
                                  level: HeadingLevel.h3,
                                ),
                                const SizedBox(height: 8),
                                BodyText(
                                  text:
                                      'Agrega productos para comenzar a comprar',
                                  size: BodyTextSize.medium,
                                ),
                                const SizedBox(height: 24),
                                PrimaryButton(
                                  label: 'Explorar Productos',
                                  icon: Icons.shopping_bag,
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
                  ),
                ),
              );
            } else if (cartState is CartError) {
              return Center(
                child: Alert(
                  title: 'Error',
                  message: cartState.message,
                  variant: AlertVariant.error,
                ),
              );
            } else {
              return const Center(child: CircularProgressIndicator());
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
        Heading(
          text: 'Productos (${cartState.itemCount})',
          level: HeadingLevel.h2,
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
    return SimpleCard(
      title: 'Resumen del Pedido',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BodyText(text: 'Subtotal', size: BodyTextSize.medium),
              BodyText(
                text: '\$${cartState.total.toStringAsFixed(2)}',
                size: BodyTextSize.medium,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BodyText(text: 'Total de productos', size: BodyTextSize.medium),
              BodyText(
                text: '${cartState.itemCount}',
                size: BodyTextSize.medium,
              ),
            ],
          ),
          const SizedBox(height: 16),
          const DividerAtom(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Heading(text: 'Total', level: HeadingLevel.h3),
              Heading(
                text: '\$${cartState.total.toStringAsFixed(2)}',
                level: HeadingLevel.h3,
              ),
            ],
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Proceder al Pago',
            icon: Icons.payment,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Funcionalidad de pago no implementada en este prototipo',
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: 'Seguir Comprando',
            icon: Icons.arrow_back,
            onPressed: () => context.go('/catalog'),
          ),
        ],
      ),
    );
  }
}
