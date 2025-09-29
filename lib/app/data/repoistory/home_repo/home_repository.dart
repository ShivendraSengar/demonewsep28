import 'package:flutter_application_3/app/data/modals/product_details/categories_modal.dart';
import 'package:flutter_application_3/app/data/modals/product_details/product_details_modal.dart';
import 'package:flutter_application_3/utils/utils.dart';

abstract class HomeRepositryImpl {
  Future<DataState<ProductDetails>> getProducts(
    int limit,
    int skip,
  );
  Future<DataState<List<CategoriesModal>>> getCategories();
}
