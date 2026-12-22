import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'product_details_logic.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<ProductDetailsLogic>();
    final p = logic.product;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          Obx(() => IconButton(
                icon: Icon(logic.favourites.isFavourite(p)
                    ? Icons.favorite
                    : Icons.favorite_border),
                color: logic.favourites.isFavourite(p) ? Colors.red : null,
                onPressed: () => logic.favourites.toggle(p),
              )),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.3,
              child: Image.network(
                p.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.blueGrey.shade100,
                  child: const Icon(Icons.image_not_supported, size: 64),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      Text(' ${p.rating}   '),
                      Text('${p.brand}  •  ${p.category}',
                          style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text('৳${p.price.toStringAsFixed(0)}',
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold)),
                      if (p.hasDiscount) ...[
                        const SizedBox(width: 10),
                        Text('৳${p.oldPrice.toStringAsFixed(0)}',
                            style: const TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough)),
                        const SizedBox(width: 8),
                        Chip(
                          label: Text('Save ${p.discountPercent}%'),
                          backgroundColor: Colors.red,
                          labelStyle: const TextStyle(color: Colors.white),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(p.description,
                      style: const TextStyle(fontSize: 15, height: 1.45)),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      const Text('Quantity',
                          style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(width: 16),
                      IconButton(
                          onPressed: logic.decrement,
                          icon: const Icon(Icons.remove_circle_outline)),
                      Obx(() => Text('${logic.state.quantity.value}',
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold))),
                      IconButton(
                          onPressed: logic.increment,
                          icon: const Icon(Icons.add_circle_outline)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: logic.addToCart,
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Add to Cart'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: logic.buyNow,
                  child: const Text('Buy Now'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
