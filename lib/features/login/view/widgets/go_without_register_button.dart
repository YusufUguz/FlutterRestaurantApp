import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

class GoWithoutRegisterButton extends StatelessWidget {
  const GoWithoutRegisterButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
          onPressed: () {},
          child: Text(
            "Giriş Yapmadan Devam Et",
            style: TextStyle(color: AppColors.appsMainColor, fontSize: 18),
          )),
    );
  }
}
