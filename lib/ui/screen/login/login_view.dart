import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'login_logic.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<LoginLogic>();
    final state = logic.state;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 48),
              const Icon(Icons.shopping_bag,
                  size: 72, color: Color(0xFF0B5394)),
              const SizedBox(height: 12),
              const Text('Welcome back',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('Log in to ShopDemo',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 36),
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
              Obx(() => TextField(
                    decoration: InputDecoration(
                      labelText: 'Password',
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
                    onPressed: state.loading.value ? null : logic.login,
                    child: state.loading.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child:
                                CircularProgressIndicator(color: Colors.white))
                        : const Text('Log In'),
                  )),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: logic.goToRegister,
                child: const Text('Create an account'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: logic.continueAsGuest,
                child: const Text('Continue as guest'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
