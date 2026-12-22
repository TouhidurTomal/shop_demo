import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'register_logic.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<RegisterLogic>();
    final state = logic.state;

    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Register for ShopDemo',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text(
                  'Your account is saved in Firebase Authentication, and your name/phone in Firestore.',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 28),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => state.name.value = v,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                onChanged: (v) => state.email.value = v,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Phone',
                  prefixIcon: Icon(Icons.phone_outlined),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                onChanged: (v) => state.phone.value = v,
              ),
              const SizedBox(height: 16),
              Obx(() => TextField(
                    decoration: InputDecoration(
                      labelText: 'Password (min 6 characters)',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(state.obscurePassword.value
                            ? Icons.visibility_off
                            : Icons.visibility),
                        onPressed: () => state.obscurePassword.toggle(),
                      ),
                    ),
                    obscureText: state.obscurePassword.value,
                    onChanged: (v) => state.password.value = v,
                  )),
              const SizedBox(height: 24),
              Obx(() => FilledButton(
                    onPressed: state.loading.value ? null : logic.register,
                    child: state.loading.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child:
                                CircularProgressIndicator(color: Colors.white))
                        : const Text('Register'),
                  )),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Get.back(),
                child: const Text('Already have an account? Log in'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
