import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../widget/product_card.dart';
import 'home_logic.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<HomeLogic>();
    final state = logic.state;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MyShop'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Get.toNamed(AppRoutes.favourites),
          ),
          Obx(() => Badge(
                label: Text('${logic.cart.count}'),
                isLabelVisible: logic.cart.count > 0,
                child: IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined),
                  onPressed: () => Get.toNamed(AppRoutes.cart),
                ),
              )),
          // Shown only when signed in (guests get a login icon instead).
          Obx(() => logic.auth.isLoggedIn
              ? IconButton(
                  icon: const Icon(Icons.logout),
                  tooltip: 'Log out',
                  onPressed: logic.logout,
                )
              : IconButton(
                  icon: const Icon(Icons.login),
                  tooltip: 'Log in',
                  onPressed: () => Get.offAllNamed(AppRoutes.login),
                )),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------------------------------------------------------------- Search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search products, brands…',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
              onChanged: logic.onSearchChanged,
              onSubmitted: logic.onSearchSubmitted,
            ),
          ),
          // ---------------------------------------------------------------- Promo banner (view_promotion / select_promotion)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: InkWell(
              onTap: logic.onBannerTap,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0B5394), Color(0xFF3D85C6)],
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Eid Sale — up to 40% off',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('On selected electronics. Tap to shop the sale.',
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ),
          ),
          // ---------------------------------------------------------------- Categories
          SizedBox(
            height: 48,
            child: Obx(() => ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final c = state.categories[i];
                    return Obx(() => ChoiceChip(
                          label: Text(c),
                          selected: state.selectedCategory.value == c,
                          onSelected: (_) => logic.selectCategory(c),
                        ));
                  },
                )),
          ),
          // ---------------------------------------------------------------- Product grid (view_item_list / select_item)
          Expanded(
            child: Obx(() {
              if (state.products.isEmpty) {
                return const Center(child: Text('No products found.'));
              }
              return RefreshIndicator(
                onRefresh: logic.refresh,
                child: GridView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.62,
                ),
                itemCount: state.products.length,
                itemBuilder: (_, i) {
                  final p = state.products[i];
                  return Obx(() => ProductCard(
                        product: p,
                        isFavourite: logic.favourites.isFavourite(p),
                        onTap: () => logic.openProduct(p),
                        onAddToCart: () => logic.addToCart(p),
                        onToggleFavourite: () => logic.favourites.toggle(p),
                      ));
                },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
