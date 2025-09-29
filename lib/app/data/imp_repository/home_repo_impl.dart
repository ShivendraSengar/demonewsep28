import 'package:dio/dio.dart';
import 'package:flutter_application_3/app/data/modals/product_details/categories_modal.dart';
import 'package:flutter_application_3/app/data/modals/product_details/product_details_modal.dart';
import 'package:flutter_application_3/app/data/repoistory/home_repo/home_repository.dart';
import 'package:flutter_application_3/utils/utils.dart';
import 'package:get/get_connect/http/src/status/http_status.dart';

class HomeReposirty implements HomeRepositryImpl {
  @override
  Future<DataState<List<CategoriesModal>>> getCategories() async {
    try {
      final httpresponse =
          await CommonRepository.getApiService().getCategories();

      if (httpresponse.response.statusCode == HttpStatus.ok) {
        final data = httpresponse.data;
        print('Response: $data');
        // data.forEach((item) => print(item.toJson()));
        return DataSuccess(data);
      }
      return DataFailed(DioException(
        requestOptions: httpresponse.response.requestOptions,
        error: httpresponse.response.statusMessage,
        response: httpresponse.response,
        type: DioExceptionType.cancel,
      ));
    } on DioException catch (e) {
      print('dio Exception in loginRepo blcLogin ${e.error}');
      print('dio Exception in loginRepo blcLogin ${e.message}');
      print('dio Exception in loginRepo blcLogin ${e.stackTrace}');
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<ProductDetails>> getProducts(int limit, int skip) async {
    try {
      final httpresponse =
          await CommonRepository.getApiService().getProducts(limit, skip);

      if (httpresponse.response.statusCode == HttpStatus.ok) {
        final data = httpresponse.data;
        print('Response: $data');
        // data.forEach((item) => print(item.toJson()));
        return DataSuccess(data);
      }
      return DataFailed(DioException(
        requestOptions: httpresponse.response.requestOptions,
        error: httpresponse.response.statusMessage,
        response: httpresponse.response,
        type: DioExceptionType.cancel,
      ));
    } on DioException catch (e) {
      print('dio Exception in loginRepo blcLogin ${e.error}');
      print('dio Exception in loginRepo blcLogin ${e.message}');
      print('dio Exception in loginRepo blcLogin ${e.stackTrace}');
      return DataFailed(e);
    }
  }
}
