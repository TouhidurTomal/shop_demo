import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'account_logic.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<AccountLogic>();
    final state = logic.state;

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: Obx(() {
        if (state.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.isGuest.value) return _guestView(logic);
        return _profileView(logic);
      }),
    );
  }

  Widget _guestView(AccountLogic logic) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.person_outline, size: 72, color: Colors.grey),
            const SizedBox(height: 12),
            const Text('You are browsing as a guest',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            const Text(
              'Log in so your activity is tied to your account (user_id) and your profile is saved.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                  onPressed: logic.goLogin, child: const Text('Log In')),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                  onPressed: logic.goRegister,
                  child: const Text('Create an account')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileView(AccountLogic logic) {
    final state = logic.state;
    final name = state.nameController.text;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 36,
                  child: Text(
                    name.isNotEmpty ? name[0].toUpperCase() : '?',
                    style: const TextStyle(fontSize: 30),
                  ),
                ),
                const SizedBox(height: 10),
                Text(name,
                    style: const TextStyle(
                        fontSize: 19, fontWeight: FontWeight.bold)),
                Text(state.email.value,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text('user_id: ${state.uid.value}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 24),
          TextField(
            controller: state.nameController,
            decoration: const InputDecoration(
              labelText: 'Full name',
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: state.phoneController,
            decoration: const InputDecoration(
              labelText: 'Phone',
              prefixIcon: Icon(Icons.phone_outlined),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: 'Email (login ID — cannot be changed)',
              prefixIcon: const Icon(Icons.email_outlined),
              border: const OutlineInputBorder(),
              hintText: state.email.value,
            ),
          ),
          const SizedBox(height: 24),
          Obx(() => FilledButton(
                onPressed: state.saving.value ? null : logic.saveProfile,
                child: state.saving.value
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(color: Colors.white))
                    : const Text('Save changes'),
              )),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: logic.logout,
            icon: const Icon(Icons.logout),
            label: const Text('Log out'),
          ),
        ],
      ),
    );
  }
}
