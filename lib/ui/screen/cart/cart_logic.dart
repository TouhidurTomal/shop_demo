import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../services/analytics_service.dart';
import '../../../services/cart_service.dart';

class CartLogic extends GetxController {
  CartService get cart => Get.find<CartService>();

  @override
  void onInit() {
    super.onInit();
    // view_cart fires when the cart screen opens (only if it has items —
    // an empty view_cart event is noise for the backend).
    if (!cart.isEmpty) {
      Get.find<AnalyticsService>().logViewCart(cart.items.toList());
    }
  }

  void checkout() {
    Get.find<AnalyticsService>().logBeginCheckout(cart.items.toList());
    Get.toNamed(AppRoutes.checkout);
  }
}
