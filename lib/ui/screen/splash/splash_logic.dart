import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../services/auth_service.dart';

class SplashLogic extends GetxController {
  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(seconds: 2), () {
      // Already signed in (Firebase Auth persists the session) → straight
      // to home; otherwise → login. "Continue as guest" on the login
      // screen still reaches home without an account.
      final auth = Get.find<AuthService>();
      Get.offNamed(auth.isLoggedIn ? AppRoutes.main : AppRoutes.login);
    });
  }
}
