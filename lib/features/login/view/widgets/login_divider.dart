import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

class LoginDivider extends StatelessWidget {
  const LoginDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: <Widget>[
      Expanded(
          child: Divider(
        thickness: 2,
        color: AppColors.appsThirdColor,
      )),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Text("VEYA"),
      ),
      Expanded(child: Divider(thickness: 2, color: AppColors.appsThirdColor)),
    ]);
  }
}
