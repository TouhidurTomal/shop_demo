import 'package:get/get.dart';

import '../../../services/cart_service.dart';
import 'main_state.dart';

class MainLogic extends GetxController {
  final state = MainState();

  CartService get cart => Get.find<CartService>();

  void changeTab(int index) => state.selectedIndex.value = index;
}
