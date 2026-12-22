import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../services/auth_service.dart';
import 'register_state.dart';

class RegisterLogic extends GetxController {
  final state = RegisterState();

  AuthService get _auth => Get.find<AuthService>();

  Future<void> register() async {
    if (state.name.value.trim().isEmpty ||
        state.email.value.trim().isEmpty ||
        state.phone.value.trim().isEmpty ||
        state.password.value.isEmpty) {
      Get.snackbar('Missing details', 'Fill in all fields to register.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    if (state.password.value.length < 6) {
      Get.snackbar('Weak password', 'Use at least 6 characters.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    state.loading.value = true;
    try {
      await _auth.register(
        name: state.name.value,
        email: state.email.value,
        phone: state.phone.value,
        password: state.password.value,
      );
      Get.offAllNamed(AppRoutes.main);
    } catch (e) {
      Get.snackbar('Registration failed', AuthService.messageFor(e),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      state.loading.value = false;
    }
  }
}
