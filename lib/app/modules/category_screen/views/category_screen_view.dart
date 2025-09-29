import 'package:flutter/material.dart';
import 'package:flutter_application_3/app/widgets/custom_colors.dart';
import 'package:flutter_application_3/app/widgets/custom_safearea.dart';
import 'package:flutter_application_3/app/widgets/custom_shimmer.dart';
import 'package:flutter_application_3/app/widgets/custom_widgets.dart';

import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../controllers/category_screen_controller.dart';

class CategoryScreenView extends GetView<CategoryScreenController> {
  const CategoryScreenView({super.key});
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
                    'Category Screen',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold), // Text ka color white
                  ),
                  centerTitle: true,
                ),
                body: Column(
                  children: [
                    const SizedBox(height: 20),
                    Obx(() {
                      if (controller.categoryImages.isEmpty) {
                        return const SizedBox(
                          height: 200,
                          child: Center(child: Text("No images")),
                        );
                      }

                      return CarouselSlider(
                        options: CarouselOptions(
                          height: 180,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true,
                          autoPlay: true,
                        ),
                        items: controller.categoryImages.map((imgUrl) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              height: 100,
                              imgUrl,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(
                                    child: CircularProgressIndicator());
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                    child: Icon(Icons.broken_image));
                              },
                            ),
                          );
                        }).toList(),
                      );
                    }),
                    Obx(() {
                      if (controller.isLoading.isTrue) {
                        return BuildShimmer(
                          child: Column(
                            children: List.generate(4, (_) => buildSkeltion()),
                          ),
                        );
                      }

                      if (controller.filteredCategory.isEmpty) {
                        return const Center(child: Text("No Category found"));
                      }

                      return Flexible(
                        child: ListView.builder(
                          itemCount: controller.filteredCategory.length,
                          itemBuilder: (context, index) {
                            final categoryName =
                                controller.filteredCategory[index];
                            return Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      categoryName.name.toString(), //
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      categoryName.url.toString(), //
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ]),
                            );
                          },
                        ),
                      );
                    }),
                  ],
                ))));
  }
}
