import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/core/models/order_item.dart';

class OrderDetailsOrderItemCard extends StatelessWidget {
  const OrderDetailsOrderItemCard({
    super.key,
    required this.food,
  });

  final OrderItem food;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFFF4F1F8),
      margin: EdgeInsets.symmetric(horizontal: 3, vertical: 5),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 10,
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    food.foodName,
                    style: TextStyle(fontSize: 15),
                  ),
                ),
              ],
            ),
            Row(
              spacing: 10,
              children: [
                Text(
                  '${food.price} ₺',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Container(
                  width: 20,
                  height: 20,
                  decoration:
                      BoxDecoration(color: AppColors.appsMainColor, borderRadius: BorderRadius.circular(40)),
                  child: Center(
                      child: Text(
                    "${food.quantity}",
                    style: TextStyle(color: AppColors.appsLightColor),
                  )),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
