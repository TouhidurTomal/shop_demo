import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../services/auth_service.dart';
import 'account_state.dart';

class AccountLogic extends GetxController {
  final state = AccountState();

  AuthService get auth => Get.find<AuthService>();

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  @override
  void onClose() {
    state.dispose();
    super.onClose();
  }

  Future<void> loadProfile() async {
    state.loading.value = true;
    final user = auth.currentUser;
    state.isGuest.value = user == null;
    if (user != null) {
      state.email.value = user.email ?? '';
      state.uid.value = user.uid;
      state.nameController.text = user.displayName ?? '';
      try {
        final profile = await auth.getProfile();
        if (profile != null) {
          state.nameController.text = profile['name'] ?? '';
          state.phoneController.text = profile['phone'] ?? '';
        }
      } catch (_) {
        // Firestore not created yet / offline — Auth fields still show.
      }
    }
    state.loading.value = false;
  }

  Future<void> saveProfile() async {
    if (state.nameController.text.trim().isEmpty) {
      Get.snackbar('Missing details', 'Name cannot be empty.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    state.saving.value = true;
    try {
      await auth.updateProfile(
        name: state.nameController.text,
        phone: state.phoneController.text,
      );
      Get.snackbar('Saved', 'Your profile was updated.',
          snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Save failed', AuthService.messageFor(e),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      state.saving.value = false;
    }
  }

  Future<void> logout() async {
    await auth.logout();
    Get.offAllNamed(AppRoutes.login);
  }

  void goLogin() => Get.offAllNamed(AppRoutes.login);
  void goRegister() => Get.toNamed(AppRoutes.register);
}
