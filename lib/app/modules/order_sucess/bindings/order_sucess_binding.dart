import 'package:get/get.dart';

import '../controllers/order_sucess_controller.dart';

class OrderSucessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderSucessController>(
      () => OrderSucessController(),
    );
  }
}
