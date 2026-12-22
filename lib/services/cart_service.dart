import 'package:get/get.dart';

import '../model/cart_item.dart';
import '../model/product.dart';
import 'analytics_service.dart';

/// Global cart state (registered permanent in main()).
/// add_to_cart / remove_from_cart are logged here, centrally, so no
/// screen can forget to fire them — the same reason Sales KPI funnels
/// all HTTP through one helper.
class CartService extends GetxService {
  final items = <CartItem>[].obs;

  AnalyticsService get _analytics => Get.find<AnalyticsService>();

  double get total => items.fold(0, (sum, c) => sum + c.lineTotal);
  int get count => items.fold(0, (sum, c) => sum + c.quantity);
  bool get isEmpty => items.isEmpty;

  CartItem? _find(Product p) {
    for (final c in items) {
      if (c.product.id == p.id) return c;
    }
    return null;
  }

  void add(Product p, {int quantity = 1}) {
    final existing = _find(p);
    if (existing != null) {
      existing.quantity += quantity;
      items.refresh();
    } else {
      items.add(CartItem(p, quantity));
    }
    _analytics.logAddToCart(p, quantity: quantity);
  }

  void remove(Product p) {
    final existing = _find(p);
    if (existing == null) return;
    items.remove(existing);
    _analytics.logRemoveFromCart(p, quantity: existing.quantity);
  }

  /// Quantity changes from the cart screen. Raising the quantity logs
  /// add_to_cart for the delta; lowering it logs remove_from_cart.
  void setQuantity(Product p, int quantity) {
    final existing = _find(p);
    if (existing == null) return;
    if (quantity <= 0) {
      remove(p);
      return;
    }
    final delta = quantity - existing.quantity;
    existing.quantity = quantity;
    items.refresh();
    if (delta > 0) {
      _analytics.logAddToCart(p, quantity: delta);
    } else if (delta < 0) {
      _analytics.logRemoveFromCart(p, quantity: -delta);
    }
  }

  void clear() => items.clear();
}
