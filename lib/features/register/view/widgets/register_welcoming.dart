import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

class RegisterWelcoming extends StatelessWidget {
  const RegisterWelcoming({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "Hesabını oluştur,siparişini vermeye başla!🍕",
      style: TextStyle(fontSize: 25, color: AppColors.appsThirdColor, fontWeight: FontWeight.bold),
    );
  }
}
