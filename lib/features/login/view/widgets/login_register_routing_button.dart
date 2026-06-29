import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/core/general_widgets/right_to_left_animation.dart';
import 'package:restaurant_app/features/register/view/register_view.dart';

class LoginRegisterRoutingButton extends StatelessWidget {
  const LoginRegisterRoutingButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            "Hesabın Yok Mu?",
            style: TextStyle(color: AppColors.appsThirdColor, fontSize: 18),
          ),
          TextButton(
              onPressed: () {
                Navigator.push(context, RightToLeftAnimation.createRoute(RegisterView()));
              },
              child: Text(
                "Hesap Oluştur",
                style: TextStyle(color: AppColors.appsMainColor, fontSize: 18),
              )),
        ],
      ),
    );
  }
}
