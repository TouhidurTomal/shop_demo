import 'package:get/get.dart';

import '../../../data/product_repository.dart';
import '../../../model/product.dart';
import '../../../routes/app_routes.dart';
import '../../../services/analytics_service.dart';
import '../../../services/cart_service.dart';
import '../../../services/favourites_service.dart';

class FavouritesLogic extends GetxController {
  final _repository = ProductRepository();

  FavouritesService get favourites => Get.find<FavouritesService>();
  CartService get cart => Get.find<CartService>();

  List<Product> get products => favourites.ids
      .map((id) => _repository.byId(id))
      .whereType<Product>()
      .toList();

  void openProduct(Product p) {
    Get.find<AnalyticsService>().logSelectItem(p, listId: 'favourites');
    Get.toNamed(AppRoutes.productDetails, arguments: p);
  }

  void addToCart(Product p) {
    cart.add(p);
    Get.snackbar('Added to cart', p.name,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 1));
  }
}
