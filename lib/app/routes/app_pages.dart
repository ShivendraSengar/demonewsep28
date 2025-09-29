import 'package:get/get.dart';

import '../modules/cart__page/bindings/cart_page_binding.dart';
import '../modules/cart__page/views/cart_page_view.dart';
import '../modules/cart_screen/bindings/cart_screen_binding.dart';
import '../modules/cart_screen/views/cart_screen_view.dart';
import '../modules/category_screen/bindings/category_screen_binding.dart';
import '../modules/category_screen/views/category_screen_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/login_page/bindings/login_page_binding.dart';
import '../modules/login_page/views/login_page_view.dart';
import '../modules/order_sucess/bindings/order_sucess_binding.dart';
import '../modules/order_sucess/views/order_sucess_view.dart';
import '../modules/product_detail_page/bindings/product_detail_page_binding.dart';
import '../modules/product_detail_page/views/product_detail_page_view.dart';
import '../modules/splash_screen/bindings/splash_screen_binding.dart';
import '../modules/splash_screen/views/splash_screen_view.dart';
import '../modules/verify_screen/bindings/verify_screen_binding.dart';
import '../modules/verify_screen/views/verify_screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN_PAGE,
      page: () => const LoginPageView(),
      binding: LoginPageBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_DETAIL_PAGE,
      page: () => const ProductDetailPageView(),
      binding: ProductDetailPageBinding(),
    ),
    GetPage(
      name: _Paths.CART_PAGE,
      page: () => const CartPageView(),
      binding: CartPageBinding(),
    ),
    GetPage(
      name: _Paths.ORDER_SUCESS,
      page: () => const OrderSucessView(),
      binding: OrderSucessBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_SCREEN,
      page: () => const VerifyScreenView(),
      binding: VerifyScreenBinding(),
    ),
    GetPage(
      name: _Paths.CART_SCREEN,
      page: () => const CartScreenView(),
      binding: CartScreenBinding(),
    ),
    GetPage(
      name: _Paths.CATEGORY_SCREEN,
      page: () => const CategoryScreenView(),
      binding: CategoryScreenBinding(),
    ),
  ];
}
