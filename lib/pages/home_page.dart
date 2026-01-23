import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../presentation/bloc/product/product_bloc.dart';
import '../presentation/bloc/product/product_event.dart';
import '../presentation/bloc/product/product_state.dart';
import '../presentation/bloc/cart/cart_bloc.dart';
import '../presentation/bloc/cart/cart_state.dart';
import '../presentation/bloc/auth/auth_bloc.dart';
import '../presentation/bloc/auth/auth_state.dart';
import '../domain/entities/product.dart';
import '../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    final currentState = context.read<ProductBloc>().state;
    if (currentState is! FeaturedProductsLoaded) {
      context.read<ProductBloc>().add(const LoadFeaturedProducts(limit: 6));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, productState) {
        final isLoading =
            productState is ProductLoading &&
            productState is! FeaturedProductsLoaded;
        final featuredProducts = productState is FeaturedProductsLoaded
            ? productState.products
            : <Product>[];
        final hasError = productState is ProductError;

        return BlocBuilder<CartBloc, CartState>(
          builder: (context, cartState) {
            final cartItemCount = cartState is CartLoaded
                ? cartState.itemCount
                : 0;

            return BlocBuilder<AuthBloc, AuthState>(
              builder: (context, authState) {
                final isAuthenticated = authState is Authenticated;

                return Scaffold(
                  appBar: AppBar(
                    title: const Text('NexBuy'),
                    actions: [
                      IconButton(
                        icon: Badge(
                          label: Text(cartItemCount.toString()),
                          child: const Icon(Icons.shopping_cart),
                        ),
                        onPressed: () => context.go('/cart'),
                      ),
                      IconButton(
                        icon: Icon(
                          isAuthenticated ? Icons.person : Icons.login,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  body: LayoutBuilder(
                        builder: (context, constraints) {
                          final isDesktop = constraints.maxWidth > 1200;
                          final crossAxisCount = isDesktop
                              ? 4
                              : (constraints.maxWidth > 600 ? 3 : 2);
                          final padding = isDesktop ? 32.0 : 16.0;

                          return SingleChildScrollView(
                            padding: EdgeInsets.all(padding),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Banner de bienvenida
                                Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          '¡Bienvenido a NexBuy!',
                                          style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        const Text(
                                          'Tu tienda en línea favorita',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        const Text(
                                          'Descubre productos increíbles con las mejores ofertas',
                                          style: TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                // Botones de acción rápida
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        icon: const Icon(Icons.shopping_bag),
                                        label: const Text('Ver Catálogo'),
                                        onPressed: () => context.go('/catalog'),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        icon: const Icon(Icons.search),
                                        label: const Text('Buscar'),
                                        onPressed: () => context.go('/search'),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),

                                // Productos destacados
                                const Text(
                                  'Productos Destacados',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),

                                isLoading
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : hasError
                                    ? Center(
                                        child: Column(
                                          children: [
                                            const Text(
                                              'Error al cargar productos',
                                              style: TextStyle(fontSize: 16),
                                            ),
                                            const SizedBox(height: 8),
                                            OutlinedButton.icon(
                                              icon: const Icon(Icons.refresh),
                                              label: const Text('Reintentar'),
                                              onPressed: () {
                                                context.read<ProductBloc>().add(
                                                  const LoadFeaturedProducts(
                                                    limit: 6,
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      )
                                    : featuredProducts.isEmpty
                                    ? const Center(
                                        child: Text(
                                          'No hay productos disponibles',
                                          style: TextStyle(fontSize: 16),
                                        ),
                                      )
                                    : GridView.builder(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: crossAxisCount,
                                              childAspectRatio: 0.78,
                                              crossAxisSpacing: 10,
                                              mainAxisSpacing: 10,
                                            ),
                                        itemCount: featuredProducts.length,
                                        itemBuilder: (context, index) {
                                          return ProductCard(
                                            product: featuredProducts[index],
                                            onTap: () => context.go(
                                              '/product/${featuredProducts[index].id}',
                                            ),
                                          );
                                        },
                                      ),
                              ],
                            ),
                          );
                        },
                      ),
                );
              },
            );
          },
        );
      },
    );
  }
}
