import 'package:flutter/material.dart';
import 'package:pablito_ds/pablito_ds.dart';
import '../domain/entities/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SimpleCard(
      onTap: onTap,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Imagen del producto
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(DesignTokens.radiusMD),
                  child: Image.network(
                    product.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.blueGrey[300],
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                ),
              ),
              BadgeAtom(
                label: product.category,
                variant: BadgeVariant.info,
                size: BadgeSize.small,
              ),
            ],
          ),
          const SizedBox(height: 4),
          BodyText(
            text: product.title,
            size: BodyTextSize.small,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          // const SizedBox(height: 4),
          // BadgeAtom(
          //   label: product.category,
          //   variant: BadgeVariant.info,
          //   size: BadgeSize.small,
          // ),
          const SizedBox(height: 4),
          Heading(
            text: '\$${product.price.toStringAsFixed(2)}',
            level: HeadingLevel.h5,
          ),
        ],
      ),
    );
  }
}
