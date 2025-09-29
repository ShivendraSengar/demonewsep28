import 'dart:developer';

import 'package:flutter_application_3/app/data/imp_repository/home_repo_impl.dart';
import 'package:flutter_application_3/app/data/modals/product_details/categories_modal.dart';
import 'package:flutter_application_3/app/data/repoistory/home_repo/home_repository.dart';
import 'package:get/get.dart';

class CategoryScreenController extends GetxController {
  RxList<String> categoryImages = <String>[].obs;
  final HomeRepositryImpl repositry = HomeReposirty();
  RxBool isLoading = false.obs;

  final filteredCategory = <CategoriesModal>[].obs;
// filter
  Future<void> filterCategory() async {
    isLoading.value = true;
    try {
      final response = await repositry.getCategories();

      if (response.data != null) {
        filteredCategory.value = response.data!;
        print("Fetched Category: ${filteredCategory.length}");
      } else {
        Get.snackbar("Failed", "No Category found.");
      }
    } catch (e, stacktrace) {
      log("Error fetching data: $e");
      log("Stacktrace: $stacktrace");
      Get.snackbar("Error", "Something went wrong. Please try again.");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    filterCategory();
    //  Live URL images assign karo
    categoryImages.assignAll([
      'https://picsum.photos/id/1011/800/400',
      'https://picsum.photos/id/1012/800/400',
      'https://picsum.photos/id/1013/800/400',
      'https://picsum.photos/id/1014/800/400',
      "https://cdn.dummyjson.com/product-images/beauty/red-lipstick/1.webp"
          "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp"
    ]);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
