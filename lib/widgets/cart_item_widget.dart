import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pablito_ds/pablito_ds.dart';
import '../presentation/bloc/cart/cart_bloc.dart';
import '../presentation/bloc/cart/cart_event.dart';
import '../domain/entities/cart_item.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem item;

  const CartItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return SimpleCard(
      content: Column(
        children: [
          // Imagen
          ClipRRect(
            borderRadius: BorderRadius.circular(DesignTokens.radiusMD),
            child: Image.network(
              item.product.image,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image_not_supported),
                );
              },
            ),
          ),

          SizedBox(height: 12),

          // Información del producto
          BodyText(
            text: item.product.title,
            size: BodyTextSize.medium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BadgeAtom(
                label: item.product.category,
                variant: BadgeVariant.info,
              ),
              Heading(
                text: '\$${item.product.price.toStringAsFixed(2)}',
                level: HeadingLevel.h4,
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () {
                  final cartBloc = context.read<CartBloc>();
                  if (item.quantity > 1) {
                    cartBloc.add(
                      UpdateCartItem(
                        productId: item.product.id,
                        quantity: item.quantity - 1,
                      ),
                    );
                  } else {
                    cartBloc.add(RemoveFromCart(item.product.id));
                  }
                },
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: BodyText(
                  text: item.quantity.toString(),
                  size: BodyTextSize.large,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  context.read<CartBloc>().add(
                    UpdateCartItem(
                      productId: item.product.id,
                      quantity: item.quantity + 1,
                    ),
                  );
                },
              ),
              Spacer(),
              // Botón eliminar
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () {
                  context.read<CartBloc>().add(RemoveFromCart(item.product.id));
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
