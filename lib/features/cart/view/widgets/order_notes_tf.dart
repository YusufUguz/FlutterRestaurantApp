import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_borders.dart';

class OrderNotesTextfield extends StatelessWidget {
  const OrderNotesTextfield({
    super.key,
    required this.orderNotesController,
  });

  final TextEditingController orderNotesController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: 1,
      controller: orderNotesController,
      decoration: InputDecoration(
          hintText: "Sipariş notlarınızı giriniz..",
          border: AppBorders.textFieldBorder,
          focusedBorder: AppBorders.textFieldBorder),
    );
  }
}
