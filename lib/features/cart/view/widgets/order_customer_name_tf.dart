import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_borders.dart';

class OrderCustomerNameTextfield extends StatelessWidget {
  const OrderCustomerNameTextfield({
    super.key,
    required this.orderCustomerNameController,
  });

  final TextEditingController orderCustomerNameController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: 1,
      controller: orderCustomerNameController,
      decoration: InputDecoration(
          hintText: "Adınızı Giriniz..",
          border: AppBorders.textFieldBorder,
          focusedBorder: AppBorders.textFieldBorder),
    );
  }
}
