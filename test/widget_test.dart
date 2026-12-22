// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:shop_demo/main.dart';
import 'package:shop_demo/services/analytics_service.dart';
import 'package:shop_demo/services/cart_service.dart';
import 'package:shop_demo/services/favourites_service.dart';

void main() {
  testWidgets('ShopDemoApp smoke test', (WidgetTester tester) async {
    Get.put(AnalyticsService(false));
    Get.put(CartService());
    Get.put(FavouritesService());

    // Build our app and trigger a frame.
    await tester.pumpWidget(const ShopDemoApp());
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Verify app starts up.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
