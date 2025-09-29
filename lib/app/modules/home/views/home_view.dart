import 'package:flutter/material.dart';
import 'package:flutter_application_3/app/data/modals/cart/cart_items.dart';
import 'package:flutter_application_3/app/modules/cart_screen/controllers/cart_screen_controller.dart';
import 'package:flutter_application_3/app/routes/app_pages.dart';
import 'package:flutter_application_3/app/widgets/custom_colors.dart';
import 'package:flutter_application_3/app/widgets/custom_safearea.dart';
import 'package:flutter_application_3/app/widgets/custom_shimmer.dart';
import 'package:flutter_application_3/app/widgets/custom_widgets.dart';

import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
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
              'ProductDetais Screen',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold), // Text ka color white
            ),
            centerTitle: true,
          ),
          body: Column(
            children: [
              10.heightBox,
              Container(
                child: TextField(
                  decoration: const InputDecoration(
                    labelText: "Search by Title or Category",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    controller.searchText.value = value;
                    controller.applyFilter();
                  },
                ),
              ).p(8),
              Obx(() {
                if (controller.isLoading.isTrue) {
                  return BuildShimmer(
                    child: Column(
                        children: List.generate(4, (_) => buildSkeltion())),
                  );
                }

                if (controller.filteredProducts.isEmpty) {
                  return const Center(child: Text("No products found"));
                }
                // Obx(() {
                //   if (controller.isLoading.value &&
                //       controller.filteredProducts.isEmpty) {
                //     return const Center(child: CircularProgressIndicator());
                //   }

                return Expanded(
                  child: ListView.builder(
                    controller: controller.scrollController,
                    itemCount: controller.filteredProducts.length +
                        (controller.hasMore
                            ? 1
                            : 0), // ✅ bottom loader ke liye +1
                    itemBuilder: (context, index) {
                      if (index < controller.filteredProducts.length) {
                        final product = controller.filteredProducts[index];
                        return Container(
                          margin: const EdgeInsets.all(8),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (product.images != null &&
                                      product.images!.isNotEmpty)
                                    Image.network(
                                      product.images!.first,
                                      height: 90,
                                      width: 120,
                                      fit: BoxFit.cover,
                                    ),
                                  const SizedBox(width: 12),

                                  // ✅ Text column with Expanded to avoid overflow
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        buildText("Title", product.title),
                                        buildText(
                                            "Description", product.description),
                                        buildText("Category", product.category),
                                        buildText("Price",
                                            product.price?.toString() ?? ''),
                                        if (product.reviews != null &&
                                            product.reviews!.isNotEmpty)
                                          buildText("Comment",
                                              product.reviews!.first.comment),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: ElevatedButton(
                                        onPressed: () {
                                          Get.toNamed(Routes.CART_SCREEN);
                                        },
                                        child: Text("Cart Screen")),
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        final cartItem = CartItem(
                                          productId: product.id ?? 0,
                                          title: product.title ?? '',
                                          price: product.price ?? 0,
                                          quantity: 1,
                                        );
                                        controller.cartController
                                            .addToCart(cartItem);
                                        Get.snackbar('Added',
                                            '${product.title} added to cart');
                                      },
                                      icon: const Icon(Icons.add_shopping_cart),
                                      label: const Text('Add'),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      } else {
                        // ✅ bottom loading indicator
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(8),
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                    },
                  ),
                );
              }),
            ],
          ),
        )));
  }

  Widget buildText(String label, String? value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "$label: ", // Label bold
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: value ?? '', // API data normal
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        5.heightBox,
      ],
    );
  }
}
