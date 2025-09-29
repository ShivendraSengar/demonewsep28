import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_3/app/data/imp_repository/home_repo_impl.dart';
import 'package:flutter_application_3/app/data/modals/product_details/categories_modal.dart';
import 'package:flutter_application_3/app/data/modals/product_details/product_details_modal.dart';
import 'package:flutter_application_3/app/data/repoistory/home_repo/home_repository.dart';
import 'package:flutter_application_3/app/modules/cart_screen/controllers/cart_screen_controller.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final cartController = Get.put(CartScreenController());
  final HomeRepositryImpl repositry = HomeReposirty();
  RxBool isLoading = false.obs;
  final filteredList = <ProductDetails>[].obs;
  RxList<Product> filteredProducts = <Product>[].obs;
  List<Product> allProducts = []; // Original list

  RxString searchText = ''.obs; // Shared search field

  final isMoreLoading = false.obs; // pagination loading (scroll ke time)
  int skip = 0; // kitna skip hua
  final limit = 20; // ek baar me kitna lana hai
  bool hasMore = true; // aur data bacha hai ya nahi

  void setProducts(List<Product> products) {
    allProducts = products;
    filteredProducts.assignAll(allProducts);
  }

  // final filteredCategory = <String>[].obs;
  final filteredCategory = <CategoriesModal>[].obs;

  Future<void> fetchProducts({bool isFirstLoad = false}) async {
    if (isFirstLoad) {
      skip = 0;
      hasMore = true;
      allProducts.clear();
      isLoading.value = true;
    } else {
      if (!hasMore || isMoreLoading.value) return;
      isMoreLoading.value = true;
    }

    try {
      final response = await repositry.getProducts(limit, skip);

      if (response.data != null && response.data!.products != null) {
        final newProducts = response.data!.products!;

        if (newProducts.isNotEmpty) {
          allProducts.addAll(newProducts);
          skip += limit; // ✅ next batch ke liye skip badhao
        }

        // agar 20 se kam aya to aur data nahi hai
        if (newProducts.length < limit) {
          hasMore = false;
        }

        /// ✅ yahan filter apply karo
        applyFilter();

        print("Fetched Products: ${allProducts.length}");
      } else {
        Get.snackbar("Failed", "No products found.");
        hasMore = false;
      }
    } catch (e, stacktrace) {
      log("Error fetching data: $e");
      log("Stacktrace: $stacktrace");
      Get.snackbar("Error", "Something went wrong. Please try again.");
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  // ------------------- Apply Filter -------------------
  void applyFilter() {
    final search = searchText.value.toLowerCase().trim();

    if (search.isEmpty) {
      filteredProducts.assignAll(allProducts);
    } else {
      final filtered = allProducts.where((product) {
        final title = product.title?.toLowerCase() ?? '';
        final category = product.category?.toLowerCase() ?? '';
        return title.contains(search) || category.contains(search);
      }).toList();

      filteredProducts.assignAll(filtered);
    }
  }

  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    fetchProducts(isFirstLoad: true);

    // scroll listener
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        fetchProducts(); // load next batch
      }
    });
  }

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
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
