import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../services/auth_service.dart';
import 'login_state.dart';

class LoginLogic extends GetxController {
  final state = LoginState();

  AuthService get _auth => Get.find<AuthService>();

  Future<void> login() async {
    if (state.email.value.trim().isEmpty || state.password.value.isEmpty) {
      Get.snackbar('Missing details', 'Enter your email and password.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    state.loading.value = true;
    try {
      await _auth.login(
        email: state.email.value,
        password: state.password.value,
      );
      Get.offAllNamed(AppRoutes.main);
    } catch (e) {
      Get.snackbar('Login failed', AuthService.messageFor(e),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      state.loading.value = false;
    }
  }

  void goToRegister() => Get.toNamed(AppRoutes.register);

  /// The demo stays usable without an account — events are still
  /// collected, just without a user_id attached.
  void continueAsGuest() => Get.offAllNamed(AppRoutes.main);
}
