import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/order_sucess_controller.dart';

class OrderSucessView extends GetView<OrderSucessController> {
  const OrderSucessView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OrderSucessView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'OrderSucessView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
