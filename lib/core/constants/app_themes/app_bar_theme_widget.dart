import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

AppBarTheme AppBarThemeWidget() {
  return AppBarTheme(
      backgroundColor: AppColors.appsMainColor,
      titleTextStyle: TextStyle(color: AppColors.appsLightColor, fontSize: 18, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: AppColors.appsLightColor));
}
