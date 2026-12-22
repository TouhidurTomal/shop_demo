import 'package:get/get.dart';

import '../ui/screen/cart/cart_binding.dart';
import '../ui/screen/cart/cart_view.dart';
import '../ui/screen/checkout/checkout_binding.dart';
import '../ui/screen/checkout/checkout_view.dart';
import '../ui/screen/favourites/favourites_binding.dart';
import '../ui/screen/favourites/favourites_view.dart';
import '../ui/screen/home/home_binding.dart';
import '../ui/screen/home/home_view.dart';
import '../ui/screen/login/login_binding.dart';
import '../ui/screen/login/login_view.dart';
import '../ui/screen/main/main_binding.dart';
import '../ui/screen/main/main_view.dart';
import '../ui/screen/register/register_binding.dart';
import '../ui/screen/register/register_view.dart';
import '../ui/screen/order_success/order_success_view.dart';
import '../ui/screen/product_details/product_details_binding.dart';
import '../ui/screen/product_details/product_details_view.dart';
import '../ui/screen/splash/splash_binding.dart';
import '../ui/screen/splash/splash_view.dart';
import 'app_routes.dart';

abstract class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainView(),
      binding: MainBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.productDetails,
      page: () => const ProductDetailsView(),
      binding: ProductDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.cart,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: AppRoutes.favourites,
      page: () => const FavouritesView(),
      binding: FavouritesBinding(),
    ),
    GetPage(
      name: AppRoutes.checkout,
      page: () => const CheckoutView(),
      binding: CheckoutBinding(),
    ),
    GetPage(
      name: AppRoutes.orderSuccess,
      page: () => const OrderSuccessView(),
    ),
  ];
}
