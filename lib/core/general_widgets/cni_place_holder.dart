import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

class CNIPlaceHolder extends StatelessWidget {
  const CNIPlaceHolder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 20,
      height: 20,
      child: Center(child: CircularProgressIndicator(color: AppColors.appsMainColor)),
    );
  }
}
