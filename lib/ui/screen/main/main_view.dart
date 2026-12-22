import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../account/account_view.dart';
import '../cart/cart_view.dart';
import '../home/home_view.dart';
import 'main_logic.dart';

/// App shell with the bottom navigation bar: Home / Cart / Account.
/// Only the selected tab is built, so tab logics are created on first
/// visit (e.g. view_cart fires when the Cart tab is first opened,
/// not at app launch).
class MainView extends StatelessWidget {
  const MainView({super.key});

  static const _tabs = [HomeView(), CartView(), AccountView()];

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<MainLogic>();

    return Scaffold(
      body: Obx(() => _tabs[logic.state.selectedIndex.value]),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
            currentIndex: logic.state.selectedIndex.value,
            onTap: logic.changeTab,
            items: [
              const BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Badge(
                  label: Text('${logic.cart.count}'),
                  isLabelVisible: logic.cart.count > 0,
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                activeIcon: Badge(
                  label: Text('${logic.cart.count}'),
                  isLabelVisible: logic.cart.count > 0,
                  child: const Icon(Icons.shopping_cart),
                ),
                label: 'Cart',
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Account',
              ),
            ],
          )),
    );
  }
}
