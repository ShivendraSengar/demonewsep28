import 'package:flutter/material.dart';
import 'package:flutter_application_3/app/widgets/custom_colors.dart';
import 'package:flutter_application_3/app/widgets/custom_safearea.dart';
import 'package:flutter_application_3/gen/assets.gen.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import '../controllers/login_page_controller.dart';

class LoginPageView extends GetView<LoginPageController> {
  const LoginPageView({super.key});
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
                    'Verifier Login',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold), // Text ka color white
                  ),
                  centerTitle: true,
                ),
                body: Container(
                  color: Colors.white,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        20.heightBox,
                        Center(
                          child: Image.asset(
                            Assets.images.appLogo.path,
                            width: 200,
                            height: 180,
                            fit: BoxFit.fill,
                          ).centered(),
                        ),
                        20.heightBox,
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Container(
                              margin: const EdgeInsets.all(
                                  0), // so that shadow is visible around
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black
                                        .withOpacity(0.2), // shadow color
                                    blurRadius: 4, // softness
                                    spreadRadius: 2, // spread of shadow
                                    offset: const Offset(
                                        0, 4), // shadow position (x, y)
                                  ),
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    spreadRadius: 2,
                                    offset: const Offset(-4, 0), // left shadow
                                  ),
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    spreadRadius: 2,
                                    offset: const Offset(4, 0), // right shadow
                                  ),
                                ],
                              ),

                              child: Container(
                                height: 350,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Column(
                                  children: [
                                    20.heightBox,
                                    Text(
                                      "VerifierS  Login".toUpperCase(),
                                      style: TextStyle(
                                          color: orange,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 24),
                                    ),
                                    20.heightBox,
                                    buildTextField(controller.email,
                                        'Enter user id', controller),
                                    20.heightBox,
                                    buildTextField1(
                                        controller.password,
                                        'Enter password',
                                        controller.isPasswordVisible,
                                        controller),
                                    20.heightBox,
                                    InkWell(
                                      onTap: () {
                                        // Get.toNamed(Routes.HOME);
                                        controller.login();
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        height: 45,
                                        width: 200,
                                        decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(8)),
                                          color: colorSaffron,
                                        ),
                                        child: "LOGIN"
                                            .text
                                            .white
                                            .size(20)
                                            .fontWeight(FontWeight.bold)
                                            .make(),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ))));
  }

  Widget buildTextField(
      TextEditingController controller, String label, tfController) {
    return Obx(() => TextField(
          controller: controller,
          focusNode: tfController.focusNode1,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(
              color: tfController.isFocused1.value ? orange : Vx.black,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Colors.blue,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: orange,
                width: 1.2,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: colorSaffron,
                width: 1.2,
              ),
            ),
          ),
        ));
  }

  Widget buildTextField1(TextEditingController controller, String label,
      RxBool isPasswordVisible, tfController) {
    return Obx(() => TextField(
          controller: controller,
          focusNode: tfController.focusNode,
          obscureText: !isPasswordVisible.value, // Toggle password visibility
          decoration: InputDecoration(
            labelText: label, // Label Text
            labelStyle: TextStyle(
                color: tfController.isFocused.value ? orange : Vx.black,
                fontSize: 18,
                fontWeight: FontWeight.w400), // Label Text color
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8), // Rounded border
              borderSide: const BorderSide(
                color: Colors.blue, // Outline border color
                width: 1.0, // Outline border width
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(8), // Rounded border when focused
              borderSide: BorderSide(
                color: colorSaffron, // Input border color when focused
                width: 1.2,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(8), // Rounded border when enabled
              borderSide: const BorderSide(
                color: Colors.black, // Input border color when not focused
                width: 1.2,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(8), // Border when error occurs
              borderSide: BorderSide(
                color: colorSaffron, // Error border color
                width: 1.2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(8), // Border when error occurs
              borderSide: BorderSide(
                color: colorSaffron, // Error border color
                width: 1.2,
              ),
            ),
            suffixIcon: Obx(
              () => IconButton(
                icon: Icon(
                  isPasswordVisible.value
                      ? Icons.visibility // Show icon (password is visible)
                      : Icons.visibility_off, // Hide icon (password is hidden)
                  color: Colors.grey,
                ),
                onPressed: () {
                  // Toggle password visibility
                  isPasswordVisible.value = !isPasswordVisible.value;
                },
              ),
            ),
          ),
        ));
  }
}
