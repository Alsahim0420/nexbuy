import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pablito_ds/pablito_ds.dart';
import '../presentation/bloc/product/product_bloc.dart';
import '../presentation/bloc/product/product_event.dart';
import '../presentation/bloc/product/product_state.dart';
import '../presentation/bloc/cart/cart_bloc.dart';
import '../presentation/bloc/cart/cart_event.dart';
import '../presentation/bloc/auth/auth_bloc.dart';
import '../presentation/bloc/auth/auth_state.dart';
import '../domain/entities/product.dart';

class ProductDetailPage extends StatefulWidget {
  final int productId;

  const ProductDetailPage({super.key, required this.productId});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(LoadProductById(widget.productId));
  }

  void _addToCart(Product product) {
    final authState = context.read<AuthBloc>().state;
    if (authState is! Authenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Debes iniciar sesión para agregar productos al carrito',
          ),
        ),
      );
      context.go('/login');
      return;
    }

    context.read<CartBloc>().add(
      AddToCart(product: product, quantity: _quantity),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.title} agregado al carrito'),
        action: SnackBarAction(
          label: 'Ver carrito',
          onPressed: () => context.go('/cart'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BaseLayout(
          header: AppHeader(
            title: 'Detalle del Producto',
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () => context.go('/home'),
            ),
          ),
          body: BlocBuilder<ProductBloc, ProductState>(
            builder: (context, state) {
              if (state is ProductLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is ProductError) {
                return Center(
                  child: Alert(
                    title: 'Error',
                    message: state.message,
                    variant: AlertVariant.error,
                  ),
                );
              }

              if (state is ProductDetailLoaded) {
                final product = state.product;
                return LayoutBuilder(
                  builder: (context, constraints) {
                    final isDesktop = constraints.maxWidth > 1200;
                    final padding = isDesktop ? 32.0 : 16.0;

                    return SingleChildScrollView(
                      padding: EdgeInsets.all(padding),
                      child: isDesktop
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildImageSection(product, isDesktop),
                                const SizedBox(width: 32),
                                Expanded(child: _buildDetailsSection(product)),
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildImageSection(product, false),
                                const SizedBox(height: 24),
                                _buildDetailsSection(product),
                              ],
                            ),
                    );
                  },
                );
              }

              return const Center(
                child: BodyText(
                  text: 'Producto no encontrado',
                  size: BodyTextSize.medium,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildImageSection(Product product, bool isDesktop) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: isDesktop ? 500 : double.infinity,
        maxHeight: isDesktop ? 600 : 400,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(DesignTokens.radiusLG),
        child: Image.network(
          product.image,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[300],
              child: const Icon(Icons.image_not_supported, size: 100),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDetailsSection(Product product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Categoría
        BadgeAtom(label: product.category, variant: BadgeVariant.info),
        const SizedBox(height: 16),

        // Título
        Heading(text: product.title, level: HeadingLevel.h1),
        const SizedBox(height: 16),

        // Precio y Rating
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Heading(
              text: '\$${product.price.toStringAsFixed(2)}',
              level: HeadingLevel.h2,
            ),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 24),
                const SizedBox(width: 8),
                BodyText(
                  text:
                      '${product.rating.rate.toStringAsFixed(1)} (${product.rating.count} reseñas)',
                  size: BodyTextSize.medium,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        const DividerAtom(),
        const SizedBox(height: 24),

        // Descripción
        Heading(text: 'Descripción', level: HeadingLevel.h3),
        const SizedBox(height: 12),
        BodyText(text: product.description, size: BodyTextSize.medium),
        const SizedBox(height: 32),

        // Cantidad y agregar al carrito
        Row(
          children: [
            Heading(text: 'Cantidad:', level: HeadingLevel.h4),
            const SizedBox(width: 16),
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: _quantity > 1
                  ? () => setState(() => _quantity--)
                  : null,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: BodyText(
                text: _quantity.toString(),
                size: BodyTextSize.large,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => setState(() => _quantity++),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Botón agregar al carrito
        PrimaryButton(
          label: 'Agregar al Carrito',
          icon: Icons.shopping_cart,
          onPressed: () => _addToCart(product),
        ),
        const SizedBox(height: 16),

        // Botón ver carrito
        SecondaryButton(
          label: 'Ver Carrito',
          icon: Icons.shopping_bag,
          onPressed: () => context.go('/cart'),
        ),
      ],
    );
  }
}
