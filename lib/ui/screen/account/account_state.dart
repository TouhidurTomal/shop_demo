import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountState {
  final loading = true.obs;
  final saving = false.obs;

  /// True when nobody is signed in (guest mode).
  final isGuest = true.obs;

  final email = ''.obs;
  final uid = ''.obs;

  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  void dispose() {
    nameController.dispose();
    phoneController.dispose();
  }
}
