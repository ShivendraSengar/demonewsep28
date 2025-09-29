import 'package:flutter/material.dart';
import 'package:flutter_application_3/app/routes/app_pages.dart';
import 'package:flutter_application_3/app/widgets/custom_colors.dart';
import 'package:flutter_application_3/app/widgets/custom_safearea.dart';
import 'package:flutter_application_3/app/widgets/custom_shimmer.dart';
import 'package:flutter_application_3/app/widgets/custom_widgets.dart';
import 'package:flutter_application_3/app/widgets/custombutton.dart';

import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import '../controllers/verify_screen_controller.dart';

class VerifyScreenView extends GetView<VerifyScreenController> {
  const VerifyScreenView({super.key});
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
            leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.arrow_back_ios),
            ),
            title: const Text(
              'Verify Screen',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold), // Text ka color white
            ),
            centerTitle: true,
          ),
          body: Obx(() {
            if (controller.isLoading.isTrue) {
              // ✅ Show shimmer while loading
              return BuildShimmer(
                child: Column(
                  children: List.generate(4, (_) => buildSkeltion()),
                ),
              );
            }

            if (controller.personDetails.value == null) {
              // ✅ Show empty state
              return const Center(
                child: Text(
                  "No data found",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              );
            }

            final person = controller.personDetails.value!;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildText("Name",
                        "${person.firstName ?? ''} ${person.lastName ?? ''}"),
                    buildText("Email", person.email),
                    buildText("Gender", person.gender),
                    buildText("Username:", person.username),
                    buildText("Address", person.address?.address),
                    buildText("Company", person.company?.name),

                    // ✅ Profile Image
                    if (person.image != null && person.image!.isNotEmpty)
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            person.image!,
                            height: 200,
                            width: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    20.heightBox,
                    CustomButton(
                        label: "Product detais",
                        onTap: () {
                          Get.toNamed(Routes.HOME);
                        }),
                    20.heightBox,
                    CustomButton(
                        label: "Category detais",
                        onTap: () {
                          Get.toNamed(Routes.CATEGORY_SCREEN);
                        })
                  ],
                ),
              ),
            );
          }),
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
