import 'package:flutter/material.dart';
import 'package:flutter_application_3/app/routes/app_pages.dart';
import 'package:flutter_application_3/app/widgets/custom_colors.dart';
import 'package:flutter_application_3/app/widgets/custom_safearea.dart';
import 'package:get/get.dart';
import '../controllers/cart_screen_controller.dart';

class CartScreenView extends GetView<CartScreenController> {
  const CartScreenView({super.key});

  @override
  Widget build(BuildContext context) {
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
              '🛒 Add Cart',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold), // Text ka color white
            ),
            centerTitle: true,
          ),
          body: Obx(() {
            if (controller.items.isEmpty) {
              return const Center(
                child: Text(
                  'Cart is empty',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              );
            }

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: controller.items.length,
                    itemBuilder: (context, index) {
                      final item = controller.items[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          title: Text(
                            item.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          subtitle: Text(
                            '₹${item.price.toStringAsFixed(2)} x ${item.quantity} = ₹${(item.price * item.quantity).toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 14),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // 🔽 Quantity - Button
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: () {
                                  final newQty = item.quantity - 1;
                                  if (newQty > 0) {
                                    controller.updateQuantity(
                                        item.productId, newQty);
                                  } else {
                                    controller.removeFromCart(item.productId);
                                  }
                                },
                              ),

                              // 🔼 Quantity + Button
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () {
                                  controller.updateQuantity(
                                      item.productId, item.quantity + 1);
                                },
                              ),

                              // 🗑 Remove Button
                              IconButton(
                                icon: const Icon(Icons.delete_outline,
                                    color: Colors.red),
                                onPressed: () {
                                  controller.removeFromCart(item.productId);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // 🧮 Total Amount Section
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12,
                          offset: Offset(0, -1),
                          blurRadius: 3),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(() => Text(
                            "Total: ₹${controller.totalAmount.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          )),
                      ElevatedButton.icon(
                        onPressed: () {
                          Get.toNamed(Routes.CART_PAGE);
                          // controller.clearCart();
                          // Get.snackbar('Success', 'Order placed successfully!');
                        },
                        icon: const Icon(Icons.payment),
                        label: Obx(
                          () => Text(
                            'Place Order (${controller.totalItems})',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        )));
  }
}
