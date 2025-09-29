import 'dart:convert';
import 'dart:developer';
import 'package:flutter_application_3/app/data/app_apis/app_apis.dart';
import 'package:flutter_application_3/app/widgets/custom_colors.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:crypto/crypto.dart';

final Dio dio = Dio();

String decryptURL(String encryptedURL, String key) {
  final urlParts = encryptedURL.split('?');
  if (urlParts.length == 2 && urlParts[1].startsWith('signature=')) {
    final url = urlParts[0];
    final signature = urlParts[1].substring('signature='.length);
    final keyBytes = utf8.encode(key);
    final urlBytes = utf8.encode(url);
    final hmacSha256 = Hmac(sha256, keyBytes);
    final expectedSignatureBytes = hmacSha256.convert(urlBytes).bytes;
    final expectedSignature = base64UrlEncode(expectedSignatureBytes);
    if (signature == expectedSignature) {
      return url;
    }
  }
  throw Exception('Invalid signature');
}

void showToastMessage(String title, String message) {
  Get.snackbar(
    title,
    message,
    duration: const Duration(seconds: 1),
    colorText: white,
    backgroundColor: orange,
    snackPosition: SnackPosition.BOTTOM,
  );
}

// final PrefUtils prefUtils = Get.find();
class CommonRepository {
  static AppApis _apiService = AppApis(getDio());

  static AppApis getApiService() {
    return _apiService;
  }

  static setApiService() {
    _apiService = AppApis(getDio());
  }

  static Dio getDio() {
    // var token = prefUtils.getToken();
    // log("token $token");
    return Dio(
      BaseOptions(
          contentType: 'application/json',
          headers: {"Authorization": "Bearer "}),
    );
  }
}

abstract class DataState<T> {
  final T? data;
  // ignore: deprecated_member_use
  final DioException? error;

  const DataState({this.data, this.error});
}

class DataSuccess<T> extends DataState<T> {
  const DataSuccess(T data) : super(data: data);
}

// class DataFailed<T> extends DataState<T> {
//   DataFailed(DioException error) : super(error: error) {
//     log("error ${error.response}");
//     try {
//       if (error.response != null && error.response!.data != null) {
//         final msg = error.response!.data is String
//             ? json.decode(error.response!.data)["msg"]
//             : error.response!.data["msg"];
//         showToastMessage("Error", msg ?? error.message);
//       } else {
//         showToastMessage("Error", error.message.toString());
//       }
//     } catch (e) {
//       showToastMessage("Error", "Something went wrong.");
//     }
//   }
// }

class DataFailed<T> extends DataState<T> {
  DataFailed(DioException error) : super(error: error) {
    log("error ${error.response.toString()}");
    showToastMessage("Error",
        json.decode(error.response.toString())["msg"] ?? error.message);
  }
}
