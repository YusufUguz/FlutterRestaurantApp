import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/core/constants/app_borders.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/core/general_widgets/tf_validations.dart';

class PhoneNumberTextfield extends StatelessWidget {
  const PhoneNumberTextfield({
    super.key,
    required this.phoneNumberController,
  });

  final TextEditingController phoneNumberController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: phoneNumberController,
      keyboardType: TextInputType.phone,
      maxLength: 10,
      validator: (value) => validateInput(value ?? "", "phone"),
      decoration: InputDecoration(
        hintText: "Telefon Numaranız",
        prefixIcon: Icon(
          FontAwesomeIcons.phone,
          color: AppColors.appsMainColor,
        ),
        border: AppBorders.textFieldBorder,
        enabledBorder: AppBorders.textFieldBorder,
        focusedBorder: AppBorders.textFieldBorder,
      ),
    );
  }
}
