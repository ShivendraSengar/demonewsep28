import 'package:flutter_application_3/app/modules/login_page/controllers/login_page_controller.dart';
import 'package:flutter_application_3/utils/pref_utis.dart';
import 'package:get/get.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashScreenController>(
      () => SplashScreenController(),
    );
    Get.lazyPut<LoginPageController>(
      () => LoginPageController(),
    );
    Get.lazyPut(() => PrefUtils());
  }
}
