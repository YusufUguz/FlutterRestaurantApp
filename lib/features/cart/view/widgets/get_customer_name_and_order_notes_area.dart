import 'package:flutter/material.dart';
import 'package:restaurant_app/core/models/cache_user.dart';
import 'package:restaurant_app/features/cart/view/widgets/order_customer_name_tf.dart';
import 'package:restaurant_app/features/cart/view/widgets/order_notes_tf.dart';

class GetCustomerNameAndOrderNotesArea extends StatelessWidget {
  const GetCustomerNameAndOrderNotesArea({
    super.key,
    required this.cacheUser,
    required this.orderCustomerNameController,
    required this.orderNotesController,
  });

  final CacheUser? cacheUser;
  final TextEditingController orderCustomerNameController;
  final TextEditingController orderNotesController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        spacing: 15,
        children: [
          Visibility(
            visible: cacheUser == null,
            child: OrderCustomerNameTextfield(orderCustomerNameController: orderCustomerNameController),
          ),
          OrderNotesTextfield(orderNotesController: orderNotesController),
        ],
      ),
    );
  }
}
