import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pablito_ds/pablito_ds.dart';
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
                  body: SafeArea(
                    bottom: false,
                    child: BaseLayout(
                      header: AppHeader(
                        title: 'NexBuy',
                        actions: [
                          IconButton(
                            icon: TextButtonAtom(
                              label: cartItemCount.toString(),
                              icon: Icons.shopping_cart,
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
                                SimpleCard(
                                  title: '¡Bienvenido a NexBuy!',
                                  subtitle: 'Tu tienda en línea favorita',
                                  content: BodyText(
                                    text:
                                        'Descubre productos increíbles con las mejores ofertas',
                                    size: BodyTextSize.medium,
                                  ),
                                ),

                                const SizedBox(height: 20),

                                // Botones de acción rápida
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      child: PrimaryButton(
                                        label: 'Ver Catálogo',
                                        icon: Icons.shopping_bag,
                                        onPressed: () => context.go('/catalog'),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: SecondaryButton(
                                        label: 'Buscar',
                                        icon: Icons.search,
                                        onPressed: () => context.go('/search'),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),

                                // Productos destacados
                                Heading(
                                  text: 'Productos Destacados',
                                  level: HeadingLevel.h2,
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
                                            BodyText(
                                              text: 'Error al cargar productos',
                                              size: BodyTextSize.medium,
                                            ),
                                            const SizedBox(height: 8),
                                            SecondaryButton(
                                              label: 'Reintentar',
                                              icon: Icons.refresh,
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
                                    ? Center(
                                        child: BodyText(
                                          text: 'No hay productos disponibles',
                                          size: BodyTextSize.medium,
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
                    ),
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
