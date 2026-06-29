import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/core/constants/app_borders.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

// ignore: must_be_immutable
class PasswordTextfield extends StatelessWidget {
  PasswordTextfield({
    super.key,
    required this.passwordController,
    this.isAgain = false,
    required this.validator,
  });

  final TextEditingController passwordController;
  bool isAgain;
  String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: passwordController,
      obscureText: true,
      validator: validator,
      decoration: InputDecoration(
        hintText: isAgain ? "Şifreniz Tekrar" : "Şifreniz",
        prefixIcon: Icon(
          FontAwesomeIcons.lock,
          color: AppColors.appsMainColor,
        ),
        border: AppBorders.textFieldBorder,
        enabledBorder: AppBorders.textFieldBorder,
        focusedBorder: AppBorders.textFieldBorder,
      ),
    );
  }
}
