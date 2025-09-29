import 'dart:developer';
import 'package:flutter_application_3/app/data/imp_repository/login_repo_impl.dart';
import 'package:flutter_application_3/app/data/modals/auth/verify_person_modal.dart';
import 'package:flutter_application_3/app/data/repoistory/login_repo/login_repository.dart';
import 'package:flutter_application_3/utils/pref_utis.dart';
import 'package:flutter_application_3/utils/utils.dart';
import 'package:get/get.dart';

class VerifyScreenController extends GetxController {
  final LoginRepo repository = LoginRepoImpl();
  final PrefUtils prefUtils = Get.find();
  RxBool isLoading = false.obs;

  // If you need the data later, keep this:
  final Rxn<VerifyPerson> personDetails = Rxn<VerifyPerson>();

  void verifyMe() async {
    try {
      isLoading.value = true;

      final token = prefUtils.getToken();
      if (token == null || token.isEmpty) {
        log('⚠️ Token not found. Please login first.');
        showToastMessage('Error', 'Please login first');
        return;
      }

      final response = await repository.verifyPerson('Bearer $token');

      if (response.data != null) {
        final person = response.data!;

        personDetails.value = person; // ✅ store parsed object
        showToastMessage('SUCCESS', 'Verification successful ✅');
        // Get.offAllNamed(Routes.HOME);
      } else {
        showToastMessage('FAILED', 'No data received');
      }
    } catch (e, st) {
      log('❌ verifyMe() error: $e\n$st');
      showToastMessage('Error', 'Something went wrong during verification');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    verifyMe();
  }
}
