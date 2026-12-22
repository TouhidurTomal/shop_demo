import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../model/cart_item.dart';
import '../model/product.dart';

/// The single funnel for every Firebase Analytics call — the same role
/// ApiBaseHelper plays for networking in Sales KPI. Screens and logic
/// classes never touch [FirebaseAnalytics] directly; they call the
/// intent-named methods below, which map 1:1 to the GA4 recommended
/// ecommerce events the backend will read from BigQuery / GA4.
///
/// Every event is also mirrored to the debug console, so you can watch
/// the funnel fire live while developing, even before Firebase is
/// configured.
class AnalyticsService extends GetxService {
  AnalyticsService(this.enabled);

  /// False until `flutterfire configure` has run and Firebase initialised.
  final bool enabled;

  static const String currency = 'BDT';

  FirebaseAnalytics? get _analytics =>
      enabled ? FirebaseAnalytics.instance : null;

  FirebaseAnalyticsObserver? get observer =>
      _analytics == null ? null : FirebaseAnalyticsObserver(analytics: _analytics!);

  // ---------------------------------------------------------------------------
  // Item mapping
  // ---------------------------------------------------------------------------

  AnalyticsEventItem itemFor(Product p, {int quantity = 1}) => AnalyticsEventItem(
        itemId: p.id,
        itemName: p.name,
        itemCategory: p.category,
        itemBrand: p.brand,
        price: p.price,
        quantity: quantity,
      );

  List<AnalyticsEventItem> itemsFor(List<CartItem> cart) =>
      cart.map((c) => itemFor(c.product, quantity: c.quantity)).toList();

  double valueOf(List<CartItem> cart) =>
      cart.fold(0, (sum, c) => sum + c.lineTotal);

  // ---------------------------------------------------------------------------
  // Generic sender — one place that talks to the SDK, logs and swallows errors
  // (analytics must never crash the shopping flow).
  // ---------------------------------------------------------------------------

  Future<void> _send(String name, Future<void> Function() call) async {
    debugPrint('[Analytics] $name');
    if (_analytics == null) return;
    try {
      await call();
    } catch (e) {
      debugPrint('[Analytics] $name failed: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // GA4 recommended ecommerce events
  // ---------------------------------------------------------------------------

  /// Fired when the home screen's product list / a category list is shown.
  Future<void> logViewItemList(List<Product> products,
          {String listId = 'home', String listName = 'Home'}) =>
      _send('view_item_list', () async {
        await _analytics!.logViewItemList(
          itemListId: listId,
          itemListName: listName,
          items: products.take(10).map((p) => itemFor(p)).toList(),
        );
      });

  /// Fired when a product card is tapped.
  Future<void> logSelectItem(Product p, {String listId = 'home'}) =>
      _send('select_item', () async {
        await _analytics!.logSelectItem(
          itemListId: listId,
          items: [itemFor(p)],
        );
      });

  /// Fired when the product details screen opens.
  Future<void> logViewItem(Product p) => _send('view_item', () async {
        await _analytics!.logViewItem(
          currency: currency,
          value: p.price,
          items: [itemFor(p)],
        );
      });

  Future<void> logAddToCart(Product p, {int quantity = 1}) =>
      _send('add_to_cart', () async {
        await _analytics!.logAddToCart(
          currency: currency,
          value: p.price * quantity,
          items: [itemFor(p, quantity: quantity)],
        );
      });

  Future<void> logRemoveFromCart(Product p, {int quantity = 1}) =>
      _send('remove_from_cart', () async {
        await _analytics!.logRemoveFromCart(
          currency: currency,
          value: p.price * quantity,
          items: [itemFor(p, quantity: quantity)],
        );
      });

  Future<void> logViewCart(List<CartItem> cart) =>
      _send('view_cart', () async {
        await _analytics!.logViewCart(
          currency: currency,
          value: valueOf(cart),
          items: itemsFor(cart),
        );
      });

  Future<void> logAddToWishlist(Product p) =>
      _send('add_to_wishlist', () async {
        await _analytics!.logAddToWishlist(
          currency: currency,
          value: p.price,
          items: [itemFor(p)],
        );
      });

  Future<void> logSearch(String term) => _send('search', () async {
        await _analytics!.logSearch(searchTerm: term);
      });

  Future<void> logViewPromotion() => _send('view_promotion', () async {
        await _analytics!.logViewPromotion(
          promotionId: 'eid_sale_2026',
          promotionName: 'Eid Sale — up to 40% off',
          creativeName: 'home_banner_eid',
          creativeSlot: 'home_top',
          locationId: 'home',
        );
      });

  Future<void> logSelectPromotion() => _send('select_promotion', () async {
        await _analytics!.logSelectPromotion(
          promotionId: 'eid_sale_2026',
          promotionName: 'Eid Sale — up to 40% off',
          creativeName: 'home_banner_eid',
          creativeSlot: 'home_top',
          locationId: 'home',
        );
      });

  Future<void> logBeginCheckout(List<CartItem> cart) =>
      _send('begin_checkout', () async {
        await _analytics!.logBeginCheckout(
          currency: currency,
          value: valueOf(cart),
          items: itemsFor(cart),
        );
      });

  Future<void> logAddShippingInfo(List<CartItem> cart, String tier) =>
      _send('add_shipping_info', () async {
        await _analytics!.logAddShippingInfo(
          currency: currency,
          value: valueOf(cart),
          shippingTier: tier,
          items: itemsFor(cart),
        );
      });

  Future<void> logAddPaymentInfo(List<CartItem> cart, String paymentType) =>
      _send('add_payment_info', () async {
        await _analytics!.logAddPaymentInfo(
          currency: currency,
          value: valueOf(cart),
          paymentType: paymentType,
          items: itemsFor(cart),
        );
      });

  /// The money event. [total] must include shipping; GA4 checks
  /// value == sum(item prices × qty) + shipping + tax, so keep it exact.
  Future<void> logPurchase({
    required String transactionId,
    required List<CartItem> cart,
    required double shipping,
  }) =>
      _send('purchase', () async {
        await _analytics!.logPurchase(
          transactionId: transactionId,
          affiliation: 'ShopDemo Flutter App',
          currency: currency,
          value: valueOf(cart) + shipping,
          shipping: shipping,
          tax: 0,
          items: itemsFor(cart),
        );
      });

  // ---------------------------------------------------------------------------
  // Auth events + user identity
  // ---------------------------------------------------------------------------

  Future<void> logSignUp() => _send('sign_up', () async {
        await _analytics!.logSignUp(signUpMethod: 'email');
      });

  Future<void> logLogin() => _send('login', () async {
        await _analytics!.logLogin(loginMethod: 'email');
      });

  /// Ties every later event to this account in GA4 (the user_id shows up
  /// in DebugView, reports and the BigQuery export). Pass null on logout.
  /// Note: events are collected with or without this — GA4 counts
  /// anonymous devices as users too; user_id just links them to a person.
  Future<void> setUserId(String? id) async {
    debugPrint('[Analytics] setUserId $id');
    try {
      await _analytics?.setUserId(id: id);
    } catch (_) {}
  }

  /// Example user property — the backend can segment reports by it.
  Future<void> setFavouriteCategory(String category) async {
    debugPrint('[Analytics] setUserProperty favourite_category=$category');
    try {
      await _analytics?.setUserProperty(
          name: 'favourite_category', value: category);
    } catch (_) {}
  }
}
