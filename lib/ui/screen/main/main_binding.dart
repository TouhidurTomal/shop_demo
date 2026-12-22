import 'package:get/get.dart';

import '../account/account_logic.dart';
import '../cart/cart_logic.dart';
import '../home/home_logic.dart';
import 'main_logic.dart';

/// The shell owns the three tab logics, so each tab's Get.find works
/// without separate routes. (The standalone /cart route still exists —
/// e.g. Buy Now pushes it — and uses CartBinding as before.)
class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainLogic());
    Get.lazyPut(() => HomeLogic());
    Get.lazyPut(() => CartLogic());
    Get.lazyPut(() => AccountLogic());
  }
}
