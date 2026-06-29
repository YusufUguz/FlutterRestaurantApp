import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restaurant_app/core/general_widgets/right_to_left_animation.dart';
import 'package:restaurant_app/core/models/order.dart';
import 'package:restaurant_app/core/models/order_item.dart';
import 'package:restaurant_app/features/cart/state/create_order_state.dart';
import 'package:restaurant_app/features/order_details/view/order_details_view.dart';
import '../../../../core/constants/app_colors.dart';

Future<dynamic> OrderCreateSuccessDialog(
    BuildContext context, CreateOrderLoadedState createOrderState, Order order, List<OrderItem> orderitems) {
  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              Image.asset(
                "assets/icons/success.png",
                width: 85,
                height: 85,
              ),
              Text(
                "Siparişiniz Alındı.",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Sipariş Bilgileri",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              Text(
                "Sipariş Numarası : ${createOrderState.order.orderId}",
                style: TextStyle(fontSize: 16),
              ),
              Text(
                "Masa Numarası : ${createOrderState.order.tableNumber}",
                style: TextStyle(fontSize: 16),
              ),
              Text(
                "Müşteri Adı : ${createOrderState.order.customerName}",
                style: TextStyle(fontSize: 16),
              ),
              Text(
                "Sipariş Tarihi : ${DateFormat("dd/MM/yyyy HH:mm").format(createOrderState.order.orderDate)}",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              Text(
                "Ödenen Ücret : ${createOrderState.order.totalPrice} TL",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.appsMainColor),
                onPressed: () {
                  Navigator.push(
                      context,
                      RightToLeftAnimation.createRoute(OrderDetailsView(
                        order: order,
                        orderItems: orderitems,
                      )));
                },
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    "Sipariş Detaylarına Git",
                    style: TextStyle(color: AppColors.appsLightColor, fontSize: 16),
                  ),
                ))
          ],
          actionsAlignment: MainAxisAlignment.center,
        );
      });
}
