import 'package:flutter/material.dart';
import 'package:restaurant_app/core/models/order.dart';

// ignore: must_be_immutable
class OrderDetailsCard extends StatelessWidget {
  OrderDetailsCard(
      {super.key,
      required this.order,
      required this.cardText,
      required this.iconPath,
      required this.orderspec});

  final Order? order;
  String iconPath;
  String cardText;
  String orderspec;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 255, 239, 239),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              Image.asset(
                "assets/icons/order_details/$iconPath.png",
                width: 50,
                height: 50,
              ),
              /* Text(
                cardText,
                style: TextStyle(fontWeight: FontWeight.bold),
              ), */
              Text(
                orderspec,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: iconPath == "table" ? 16 : 14),
              ),
            ]),
      ),
    );
  }
}
