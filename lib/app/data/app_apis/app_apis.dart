import 'package:flutter_application_3/app/data/modals/auth/login_response_modal.dart';
import 'package:flutter_application_3/app/data/modals/auth/verify_person_modal.dart';
import 'package:flutter_application_3/app/data/modals/product_details/categories_modal.dart';
import 'package:flutter_application_3/app/data/modals/product_details/product_details_modal.dart';
import 'package:flutter_application_3/utils/const.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
part 'app_apis.g.dart';

@RestApi(baseUrl: baseUrl)
abstract class AppApis {
  factory AppApis(Dio dio, {String baseUrl}) = _AppApis;

  // Login Api
  @POST('auth/login')
  // ignore: avoid_types_as_parameter_names
  Future<HttpResponse<LoginResponseModal>> auth(@Body() loginparams);
  @GET('auth/me')
  Future<HttpResponse<VerifyPerson>> verifyPerson(
    @Header("Authorization") String token,
  );
  // Product Detais
  @GET("products")
  Future<HttpResponse<ProductDetails>> getProducts(
    @Query("limit") int limit,
    @Query("skip") int skip,
  );
  // Categories
  @GET("products/categories")
  Future<HttpResponse<List<CategoriesModal>>> getCategories();
}
