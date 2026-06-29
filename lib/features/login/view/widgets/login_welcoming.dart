import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

class LoginWelcoming extends StatelessWidget {
  const LoginWelcoming({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Merhaba👋",
          style: TextStyle(fontSize: 25, color: AppColors.appsMainColor, fontWeight: FontWeight.bold),
        ),
        Text(
          "Hoşgeldiniz!",
          style: TextStyle(fontSize: 23, color: AppColors.appsThirdColor),
        ),
      ],
    );
  }
}
