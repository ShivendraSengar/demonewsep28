import 'package:flutter_application_3/app/data/modals/auth/login_response_modal.dart';
import 'package:flutter_application_3/app/data/modals/auth/verify_person_modal.dart';
import 'package:flutter_application_3/app/data/params/login_params.dart';
import 'package:flutter_application_3/utils/utils.dart';

abstract class LoginRepo {
  Future<DataState<LoginResponseModal>> auth(LoginParams param);
  Future<DataState<VerifyPerson>> verifyPerson(String token);
}
