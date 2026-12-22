import 'package:get/get.dart';

import '../model/product.dart';
import 'analytics_service.dart';

/// Wishlist state (registered permanent in main()).
/// add_to_wishlist is a GA4 recommended event, so adding a favourite
/// logs it; removing one has no standard event and logs nothing.
class FavouritesService extends GetxService {
  final ids = <String>{}.obs;

  bool isFavourite(Product p) => ids.contains(p.id);

  void toggle(Product p) {
    if (ids.contains(p.id)) {
      ids.remove(p.id);
    } else {
      ids.add(p.id);
      Get.find<AnalyticsService>().logAddToWishlist(p);
    }
  }
}
