import 'package:flutter/material.dart';

import '../../model/product.dart';

/// Product tile used by Home and Favourites.
class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavourite;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;
  final VoidCallback onToggleFavourite;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavourite,
    required this.onTap,
    required this.onAddToCart,
    required this.onToggleFavourite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 1.4,
                  child: Image.network(
                    product.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: Colors.blueGrey.shade100,
                      child: const Icon(Icons.image_not_supported, size: 40),
                    ),
                  ),
                ),
                if (product.hasDiscount)
                  Positioned(
                    left: 8,
                    top: 8,
                    child: Chip(
                      label: Text('-${product.discountPercent}%'),
                      backgroundColor: Colors.red,
                      labelStyle:
                          const TextStyle(color: Colors.white, fontSize: 11),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: IconButton(
                    icon: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                      color: isFavourite ? Colors.red : Colors.white,
                    ),
                    onPressed: onToggleFavourite,
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 14, color: Colors.amber),
                        Text(' ${product.rating}',
                            style: const TextStyle(fontSize: 12)),
                        Text('  •  ${product.brand}',
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Text('৳${product.price.toStringAsFixed(0)}',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15)),
                        if (product.hasDiscount) ...[
                          const SizedBox(width: 6),
                          Text('৳${product.oldPrice.toStringAsFixed(0)}',
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                  decoration: TextDecoration.lineThrough)),
                        ],
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.add_shopping_cart),
                          onPressed: onAddToCart,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
