import 'package:flutter/material.dart';
import 'package:restaurant_app/core/models/order.dart';

class OrderDetailsOrderNotesSection extends StatelessWidget {
  const OrderDetailsOrderNotesSection({
    super.key,
    required this.order,
  });

  final Order? order;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: 5,
      children: [
        Text(
          "Sipariş Notu",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(order?.orderNotes ?? ""),
      ],
    );
  }
}
