import 'package:get/get.dart';

import 'favourites_logic.dart';

class FavouritesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FavouritesLogic());
  }
}
