import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widget/product_card.dart';
import 'favourites_logic.dart';

class FavouritesView extends StatelessWidget {
  const FavouritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<FavouritesLogic>();

    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      body: Obx(() {
        final products = logic.products;
        if (products.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                SizedBox(height: 12),
                Text('No favourites yet — tap the heart on any product'),
              ],
            ),
          );
        }
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.62,
          ),
          itemCount: products.length,
          itemBuilder: (_, i) {
            final p = products[i];
            return ProductCard(
              product: p,
              isFavourite: true,
              onTap: () => logic.openProduct(p),
              onAddToCart: () => logic.addToCart(p),
              onToggleFavourite: () => logic.favourites.toggle(p),
            );
          },
        );
      }),
    );
  }
}
