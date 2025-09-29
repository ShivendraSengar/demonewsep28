import 'package:flutter_application_3/utils/pref_utis.dart';
import 'package:get/get.dart';

import '../controllers/login_page_controller.dart';

class LoginPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginPageController>(
      () => LoginPageController(),
    );
    Get.lazyPut<PrefUtils>(
      () => PrefUtils(),
    );
  }
}
