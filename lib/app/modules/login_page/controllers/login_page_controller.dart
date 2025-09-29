import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_3/app/data/imp_repository/login_repo_impl.dart';
import 'package:flutter_application_3/app/data/modals/auth/login_response_modal.dart';
import 'package:flutter_application_3/app/data/params/login_params.dart';
import 'package:flutter_application_3/app/data/repoistory/login_repo/login_repository.dart';
import 'package:flutter_application_3/utils/pref_utis.dart';
import 'package:flutter_application_3/utils/utils.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class LoginPageController extends GetxController {
  var isPasswordVisible = false.obs; // Observable to track password visibility

  TextEditingController email =
      TextEditingController(text: kDebugMode ? "emilys" : "");
  //text: kDebugMode ? "raviranjan.km520@gmail.com" : "");

  TextEditingController password =
      TextEditingController(text: kDebugMode ? "emilyspass" : "");
  final focusNode = FocusNode();
  final focusNode1 = FocusNode();
  final isFocused = false.obs;
  final isFocused1 = false.obs;
  Rx isLoading = false.obs;
  final PrefUtils prefUtils = Get.find();
  final LoginRepo repository = LoginRepoImpl();

  LoginResponseModal? loginData;

  static const String authTokenKey = 'authToken';

  Future<void> login() async {
    try {
      isLoading.value = true;

      final param = LoginParams()
        ..username = email.text.trim()
        ..password = password.text.trim();

      final response = await repository.auth(param);

      if (response.data != null) {
        loginData = response.data;

        // ✅ Save token and other user info
        prefUtils.saveToken(loginData?.accessToken ?? '');
        prefUtils.saveId(loginData?.id?.toString() ?? '');
        prefUtils.saveMobile(
            loginData?.username ?? ''); // DummyJSON mein mobile nahi hai
        prefUtils.savereferralcode(''); // not available in DummyJSON

        showToastMessage('Login Successful', 'Welcome ${loginData?.firstName}');
        Get.offAllNamed(Routes.VERIFY_SCREEN, arguments: [email.text]);

        print("ID: ${loginData?.id}");
        print("Email: ${loginData?.email}");
        print("Token: ${loginData?.accessToken}");
      } else {
        showToastMessage('Login Failed', 'No data received');
      }
    } catch (err) {
      log("Login error: $err");
      showToastMessage('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    focusNode.addListener(() {
      isFocused.value = focusNode.hasFocus;
    });
    focusNode1.addListener(() {
      isFocused1.value = focusNode1.hasFocus;
    });
  }
}
