import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'firebase_options.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'services/analytics_service.dart';
import 'services/auth_service.dart';
import 'services/cart_service.dart';
import 'services/favourites_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // The app still runs before Firebase is configured (i.e. before
  // `flutterfire configure` has been run): AnalyticsService then no-ops
  // and mirrors every event to the debug console instead.
  var firebaseReady = false;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseReady = true;
  } catch (e) {
    debugPrint('Firebase not configured yet — analytics disabled: $e');
  }

  Get.put(AnalyticsService(firebaseReady), permanent: true);
  Get.put(AuthService(firebaseReady), permanent: true);
  Get.put(CartService(), permanent: true);
  Get.put(FavouritesService(), permanent: true);

  runApp(const ShopDemoApp());
}

class ShopDemoApp extends StatelessWidget {
  const ShopDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final analytics = Get.find<AnalyticsService>();
    return GetMaterialApp(
      title: 'ShopDemo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0B5394),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
      // Automatic screen_view events for every route change.
      navigatorObservers:
          analytics.observer != null ? [analytics.observer!] : [],
    );
  }
}
