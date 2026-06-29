import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

class GoBackLoginButton extends StatelessWidget {
  const GoBackLoginButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            "Giriş Ekranına Dön",
            style: TextStyle(color: AppColors.appsMainColor, fontSize: 18),
          )),
    );
  }
}
