import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../services/analytics_service.dart';
import '../../../services/cart_service.dart';
import 'checkout_state.dart';

class CheckoutLogic extends GetxController {
  final state = CheckoutState();

  CartService get cart => Get.find<CartService>();
  AnalyticsService get _analytics => Get.find<AnalyticsService>();

  double get grandTotal => cart.total + state.shippingCost;

  void selectShipping(String tier) {
    state.shippingTier.value = tier;
    _analytics.logAddShippingInfo(cart.items.toList(), tier);
  }

  void selectPayment(String method) {
    state.paymentMethod.value = method;
    _analytics.logAddPaymentInfo(cart.items.toList(), method);
  }

  Future<void> placeOrder() async {
    if (state.name.value.trim().isEmpty ||
        state.address.value.trim().isEmpty ||
        state.phone.value.trim().isEmpty) {
      Get.snackbar('Missing details',
          'Please fill in name, address and phone to place the order.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    state.placing.value = true;

    // Demo checkout: no real payment gateway. The purchase event is the
    // point of the exercise — it fires with a unique transaction_id,
    // exactly like a real order confirmation would.
    final transactionId =
        'TXN-${DateTime.now().millisecondsSinceEpoch}';
    await _analytics.logPurchase(
      transactionId: transactionId,
      cart: cart.items.toList(),
      shipping: state.shippingCost,
    );

    cart.clear();
    state.placing.value = false;
    Get.offNamed(AppRoutes.orderSuccess, arguments: transactionId);
  }
}
