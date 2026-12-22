import 'package:get/get.dart';

import '../../../data/product_repository.dart';
import '../../../model/product.dart';
import '../../../routes/app_routes.dart';
import '../../../services/analytics_service.dart';
import '../../../services/auth_service.dart';
import '../../../services/cart_service.dart';
import '../../../services/favourites_service.dart';
import 'home_state.dart';

class HomeLogic extends GetxController {
  final state = HomeState();
  final _repository = ProductRepository();

  AnalyticsService get _analytics => Get.find<AnalyticsService>();
  CartService get cart => Get.find<CartService>();
  FavouritesService get favourites => Get.find<FavouritesService>();

  @override
  void onInit() {
    super.onInit();
    state.categories.assignAll(_repository.getCategories());
    _refresh();
    // view_promotion: the Eid Sale banner is visible on first paint.
    _analytics.logViewPromotion();
  }

  void _refresh() {
    final list = _repository.filter(
      category: state.selectedCategory.value,
      query: state.searchQuery.value,
    );
    state.products.assignAll(list);
    _analytics.logViewItemList(
      list,
      listId: state.selectedCategory.value.toLowerCase().replaceAll(' ', '_'),
      listName: state.selectedCategory.value,
    );
  }

  /// Pull-to-refresh: reloads the list (and re-fires view_item_list,
  /// exactly like a real catalogue refetch would).
  @override
  Future<void> refresh() async {
    await Future.delayed(const Duration(milliseconds: 600));
    _refresh();
  }

  void selectCategory(String category) {
    state.selectedCategory.value = category;
    _analytics.setFavouriteCategory(category);
    _refresh();
  }

  void onSearchChanged(String query) {
    state.searchQuery.value = query;
    _refresh();
  }

  void onSearchSubmitted(String query) {
    if (query.trim().isNotEmpty) _analytics.logSearch(query.trim());
  }

  void openProduct(Product p) {
    _analytics.logSelectItem(p,
        listId: state.selectedCategory.value.toLowerCase());
    Get.toNamed(AppRoutes.productDetails, arguments: p);
  }

  void onBannerTap() {
    _analytics.logSelectPromotion();
    selectCategory('Electronics'); // the sale banner lands on Electronics
  }

  void addToCart(Product p) {
    cart.add(p);
    Get.snackbar('Added to cart', p.name,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 1));
  }

  AuthService get auth => Get.find<AuthService>();

  Future<void> logout() async {
    await auth.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}
