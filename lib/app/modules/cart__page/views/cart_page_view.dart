import 'package:flutter/material.dart';
import 'package:flutter_application_3/app/modules/cart_screen/controllers/cart_screen_controller.dart';
import 'package:flutter_application_3/app/widgets/custom_colors.dart';
import 'package:flutter_application_3/app/widgets/custom_safearea.dart';
import 'package:get/get.dart';
import '../controllers/cart_page_controller.dart';

class CartPageView extends GetView<CartPageController> {
  const CartPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartScreenController>();

    // return Scaffold(
    //   appBar: AppBar(title: Text('Place Order')),

    CustomSafeArea.setStatusBarColor(colorSaffron,
        iconBrightness: Brightness.light);

    return Container(
        color: colorSaffron,
        child: SafeArea(
            child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            iconTheme: const IconThemeData(color: Colors.white),
            backgroundColor: orange,
            title: const Text(
              'Place Order',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold), // Text ka color white
            ),
            centerTitle: true,
          ),
          body: Obx(() {
            if (cartController.items.isEmpty) {
              return Center(child: Text('Your cart is empty'));
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🧍 Address Section (Dummy)
                  Text('📍 Delivery Address',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Shivendra Singh\n123 MG Road, Lucknow\n📞 9876543210',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),

                  SizedBox(height: 20),

                  // 🧾 Order Summary (Cart Items)
                  Text('🧾 Order Summary',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ...cartController.items.map((item) => ListTile(
                        title: Text(item.title),
                        subtitle: Text('Qty: ${item.quantity}'),
                        trailing: Text('₹${item.price * item.quantity}'),
                      )),

                  Divider(),

                  // 💰 Price Breakdown
                  ListTile(
                    title: Text('Subtotal'),
                    trailing: Text(
                        '₹${cartController.totalAmount.toStringAsFixed(2)}'),
                  ),
                  ListTile(
                    title: Text('Shipping'),
                    trailing: Text('₹0'),
                  ),
                  ListTile(
                    title: Text('Total',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    trailing: Text(
                      '₹${cartController.totalAmount.toStringAsFixed(2)}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),

                  SizedBox(height: 20),

                  // 💳 Payment Method (dummy)
                  Text('💳 Payment Method',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  RadioListTile(
                    value: 'COD',
                    groupValue: 'COD',
                    onChanged: (_) {},
                    title: Text('Cash on Delivery'),
                  ),

                  SizedBox(height: 20),

                  // ✅ Place Order Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        cartController.clearCart();
                        Get.snackbar('Order Placed',
                            'Your order has been placed successfully');
                        Get.back(); // navigate back
                      },
                      child: Text('✅ Confirm Order'),
                    ),
                  ),
                ],
              ),
            );
          }),
        )));
  }
}
