import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/core/constants/app_borders.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/core/general_widgets/tf_validations.dart';

class NameSurnameTextfield extends StatelessWidget {
  const NameSurnameTextfield({
    super.key,
    required this.passwordController,
  });

  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: passwordController,
      validator: (value) => validateInput(value ?? "", "namesurname"),
      decoration: InputDecoration(
        hintText: "Adınız Soyadınız",
        prefixIcon: Icon(
          FontAwesomeIcons.solidUser,
          color: AppColors.appsMainColor,
        ),
        border: AppBorders.textFieldBorder,
        enabledBorder: AppBorders.textFieldBorder,
        focusedBorder: AppBorders.textFieldBorder,
      ),
    );
  }
}
