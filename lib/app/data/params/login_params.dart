// To parse this JSON data, do
//
//     final loginParams = loginParamsFromJson(jsonString);

import 'dart:convert';

LoginParams loginParamsFromJson(String str) =>
    LoginParams.fromJson(json.decode(str));

String loginParamsToJson(LoginParams data) => json.encode(data.toJson());

class LoginParams {
  String? username;
  String? password;

  LoginParams({
    this.username,
    this.password,
  });

  factory LoginParams.fromJson(Map<String, dynamic> json) => LoginParams(
        username: json["username"],
        password: json["password"],
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "password": password,
      };
}
