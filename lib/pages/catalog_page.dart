import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pablito_ds/pablito_ds.dart';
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
              body: SafeArea(
                bottom: false,
                child: BaseLayout(
                  header: AppHeader(
                    title: 'Catálogo',
                    leading: IconButton(
                      icon: Icon(Icons.arrow_back),
                      onPressed: () => context.go('/home'),
                    ),
                    actions: [
                      IconButton(
                        icon: TextButtonAtom(
                          label: cartItemCount.toString(),
                          icon: Icons.shopping_cart,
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
                                    Heading(
                                      text: 'Categorías',
                                      level: HeadingLevel.h3,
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
                                    child: Alert(
                                      title: 'Error',
                                      message: productState.message,
                                      variant: AlertVariant.error,
                                    ),
                                  )
                                : productState is ProductLoaded &&
                                      productState.products.isEmpty
                                ? Center(
                                    child: BodyText(
                                      text: 'No hay productos disponibles',
                                      size: BodyTextSize.medium,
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
                ),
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
          TextButtonAtom(
            label: 'Todas las categorías',
            onPressed: () =>
                context.read<ProductBloc>().add(const FilterByCategory(null)),
          ),
        ...productState.categories.map((category) {
          final isSelected = productState.selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SizedBox(
              width: double.infinity,
              child: isSelected
                  ? PrimaryButton(
                      label: category,
                      onPressed: () => context.read<ProductBloc>().add(
                        const FilterByCategory(null),
                      ),
                    )
                  : SecondaryButton(
                      label: category,
                      onPressed: () => context.read<ProductBloc>().add(
                        FilterByCategory(category),
                      ),
                    ),
            ),
          );
        }),
      ],
    );
  }
}
