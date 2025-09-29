import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_application_3/app/data/modals/auth/login_response_modal.dart';
import 'package:flutter_application_3/app/data/modals/auth/verify_person_modal.dart';
import 'package:flutter_application_3/app/data/params/login_params.dart';
import 'package:flutter_application_3/app/data/repoistory/login_repo/login_repository.dart';
import 'package:flutter_application_3/utils/utils.dart';

class LoginRepoImpl implements LoginRepo {
  @override
  Future<DataState<LoginResponseModal>> auth(LoginParams param) async {
    try {
      var httpresponse = await CommonRepository.getApiService().auth(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        print("asss${httpresponse.data.toJson()}");
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<VerifyPerson>> verifyPerson(String token) async {
    try {
      var httpresponse =
          await CommonRepository.getApiService().verifyPerson(token);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        print("asss${httpresponse.data.toJson()}");
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }
}
