import 'dart:convert';

RegisterModel userRegisterFromJson(String str) => RegisterModel.fromJson(json.decode(str));

String userRegisterToJson(RegisterModel data) => json.encode(data.toJson());

class RegisterModel {
  String fullName;
  String email;
  String password;
  String phoneNumber;

  RegisterModel(
      {required this.fullName, required this.email, required this.password, required this.phoneNumber});

  factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
      fullName: json["fullName"],
      email: json["email"],
      password: json["password"],
      phoneNumber: json["phoneNumber"]);

  Map<String, dynamic> toJson() =>
      {"fullName": fullName, "email": email, "password": password, "phoneNumber": phoneNumber};
}
