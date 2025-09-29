import 'package:flutter_application_3/utils/pref_utis.dart';
import 'package:get/get.dart';

import '../controllers/verify_screen_controller.dart';

class VerifyScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerifyScreenController>(
      () => VerifyScreenController(),
    );
    Get.lazyPut<PrefUtils>(
      () => PrefUtils(),
    );
  }
}
