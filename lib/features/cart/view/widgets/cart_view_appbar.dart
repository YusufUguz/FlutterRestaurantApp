import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

class CartViewAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CartViewAppbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
        title: Text(
          'Yemek Sepetim',
          style: TextStyle(color: AppColors.appsLightColor),
        ),
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              FontAwesomeIcons.chevronLeft,
              color: AppColors.appsLightColor,
            )),
        backgroundColor: AppColors.appsMainColor);
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
