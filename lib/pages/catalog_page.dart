import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../presentation/bloc/product/product_bloc.dart';
import '../presentation/bloc/product/product_event.dart';
import '../presentation/bloc/product/product_state.dart';
import '../presentation/bloc/cart/cart_bloc.dart';
import '../presentation/bloc/cart/cart_state.dart';
import '../widgets/product_card.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductBloc>().add(const LoadProducts());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, productState) {
        return BlocBuilder<CartBloc, CartState>(
          builder: (context, cartState) {
            final cartItemCount = cartState is CartLoaded
                ? cartState.itemCount
                : 0;

            return Scaffold(
              appBar: AppBar(
                title: const Text('Catálogo'),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => context.go('/home'),
                ),
                actions: [
                  IconButton(
                    icon: Badge(
                      label: Text(cartItemCount.toString()),
                      child: const Icon(Icons.shopping_cart),
                    ),
                    onPressed: () => context.go('/cart'),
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

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Filtro de categorías (sidebar en desktop)
                          if (isDesktop)
                            SizedBox(
                              width: 250,
                              child: Padding(
                                padding: EdgeInsets.all(padding),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Categorías',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    _buildCategoryFilter(
                                      productState,
                                      isDesktop,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          // Lista de productos
                          Expanded(
                            child: productState is ProductLoading
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : productState is ProductError
                                ? Center(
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
                                              productState.message,
                                              style: const TextStyle(fontSize: 14),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                : productState is ProductLoaded &&
                                      productState.products.isEmpty
                                ? const Center(
                                    child: Text(
                                      'No hay productos disponibles',
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  )
                                : productState is ProductLoaded
                                ? SingleChildScrollView(
                                    padding: EdgeInsets.all(padding),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Filtro móvil
                                        if (!isDesktop) ...[
                                          _buildCategoryFilter(
                                            productState,
                                            isDesktop,
                                          ),
                                          const SizedBox(height: 16),
                                        ],

                                        // Grid de productos
                                        GridView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: crossAxisCount,
                                                childAspectRatio: 0.75,
                                                crossAxisSpacing: 16,
                                                mainAxisSpacing: 16,
                                              ),
                                          itemCount:
                                              productState.products.length,
                                          itemBuilder: (context, index) {
                                            final product =
                                                productState.products[index];
                                            return ProductCard(
                                              product: product,
                                              onTap: () => context.go(
                                                '/product/${product.id}',
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  )
                                : const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                          ),
                        ],
                      );
                    },
                  ),
            );
          },
        );
      },
    );
  }

  Widget _buildCategoryFilter(ProductState productState, bool isDesktop) {
    if (productState is! ProductLoaded) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isDesktop)
          TextButton(
            onPressed: () =>
                context.read<ProductBloc>().add(const FilterByCategory(null)),
            child: const Text('Todas las categorías'),
          ),
        ...productState.categories.map((category) {
          final isSelected = productState.selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SizedBox(
              width: double.infinity,
              child: isSelected
                  ? ElevatedButton(
                      onPressed: () => context.read<ProductBloc>().add(
                        const FilterByCategory(null),
                      ),
                      child: Text(category),
                    )
                  : OutlinedButton(
                      onPressed: () => context.read<ProductBloc>().add(
                        FilterByCategory(category),
                      ),
                      child: Text(category),
                    ),
            ),
          );
        }),
      ],
    );
  }
}
