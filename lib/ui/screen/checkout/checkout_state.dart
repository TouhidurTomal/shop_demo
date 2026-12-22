import 'package:get/get.dart';

class CheckoutState {
  final name = ''.obs;
  final address = ''.obs;
  final phone = ''.obs;

  /// 'standard' = free, 'express' = ৳120
  final shippingTier = 'standard'.obs;

  /// 'cod' | 'card' | 'bkash' (demo only — no real payment)
  final paymentMethod = 'cod'.obs;

  final placing = false.obs;

  double get shippingCost => shippingTier.value == 'express' ? 120 : 0;
}
