import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_3/app/modules/login_page/views/login_page_view.dart';

import 'package:get/get.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(0.0),
        child: AnimatedSplashScreen(
          splashIconSize: double.infinity,
          splash: Image.asset(
            'images/splash_new.png', // Path to your splash image
            height: Get.height,
            width: Get.width,
            fit: BoxFit.fill, // Ensures the image covers the whole screen
          ),
          duration: 2000, // Duration of splash screen in milliseconds
          nextScreen: const LoginPageView(), // The next screen after splash
          splashTransition: SplashTransition
              .fadeTransition, // You can change the transition type
          // pageTransitionType: PageTransitionType.scale,  // You can change the page transition type
        ),
      ),
    );
  }
}
