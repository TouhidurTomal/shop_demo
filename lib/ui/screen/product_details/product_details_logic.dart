import 'package:get/get.dart';

import '../../../model/product.dart';
import '../../../routes/app_routes.dart';
import '../../../services/analytics_service.dart';
import '../../../services/cart_service.dart';
import '../../../services/favourites_service.dart';
import 'product_details_state.dart';

class ProductDetailsLogic extends GetxController {
  final state = ProductDetailsState();
  late final Product product;

  CartService get cart => Get.find<CartService>();
  FavouritesService get favourites => Get.find<FavouritesService>();

  @override
  void onInit() {
    super.onInit();
    product = Get.arguments as Product;
    // view_item fires exactly once, when the details screen opens.
    Get.find<AnalyticsService>().logViewItem(product);
  }

  void increment() => state.quantity.value++;
  void decrement() {
    if (state.quantity.value > 1) state.quantity.value--;
  }

  void addToCart() {
    cart.add(product, quantity: state.quantity.value);
    Get.snackbar('Added to cart', product.name,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 1));
  }

  void buyNow() {
    cart.add(product, quantity: state.quantity.value);
    Get.toNamed(AppRoutes.cart);
  }
}
