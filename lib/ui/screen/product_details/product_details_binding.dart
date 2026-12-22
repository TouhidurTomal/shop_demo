import 'package:get/get.dart';

import 'product_details_logic.dart';

class ProductDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProductDetailsLogic());
  }
}
