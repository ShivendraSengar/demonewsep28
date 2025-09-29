import 'package:flutter/services.dart';

class CustomSafeArea {
  /// Set status bar color and icon brightness
  static void setStatusBarColor(Color color,
      {Brightness iconBrightness = Brightness.light}) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: color,
      statusBarIconBrightness: iconBrightness,
    ));
  }
}
