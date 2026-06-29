import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/features/order_details/view_model/order_details_state.dart';
import 'package:restaurant_app/features/order_details/view_model/order_details_view_model.dart';

class OrderStatusCard extends StatelessWidget {
  const OrderStatusCard({
    super.key,
  });

  Map<String, String> determineOrderStatus(int orderID) {
    switch (orderID) {
      case 1:
        return {
          "image": "assets/gifs/order_statusses/alindi.gif",
          "text": "Siparişiniz Alındı, en kısa sürede hazırlanmaya başlayacak."
        };
      case 4:
        return {
          "image": "assets/gifs/order_statusses/hazirlaniyor.gif",
          "text": "Siparişiniz Hazırlanıyor, en kısa sürede masanıza teslim edilecek."
        };
      case 5:
        return {
          "image": "assets/gifs/order_statusses/masaya_iletildi.gif",
          "text": "Siparişiniz masanıza iletildi,Afiyet olsun!"
        };
      case 6:
        return {
          "image": "assets/gifs/order_statusses/tamamlandi.gif",
          "text": "Siparişiniz tamamlandı,yine bekleriz."
        };
      case 7:
        return {"image": "assets/gifs/order_statusses/iptal.gif", "text": "Siparişiniz iptal edildi."};
      default:
        return {"image": "assets/icons/nodata.png", "text": "Sipariş Durumu Bilinmiyor."};
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: BlocBuilder<OrderDetailsViewModel, OrderDetailsState>(builder: (context, state) {
          if (state is OrderDetailsLoadingState) {
            return SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColors.appsMainColor,
                ),
              ),
            );
          } else if (state is OrderDetailsErrorState) {
            return Center(
                child: Text(
              state.errorMessage,
              style: TextStyle(color: AppColors.appsThirdColor),
            ));
          } else if (state is OrderDetailsLoadedState) {
            final orderStatus = determineOrderStatus(state.order.orderStatus);
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 8,
              children: [
                Image.asset(
                  orderStatus["image"] ?? "",
                  width: 75,
                  height: 75,
                ),
                Expanded(
                  child: Text(
                    orderStatus["text"] ?? "",
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          } else {
            return SizedBox.shrink();
          }
        }),
      ),
    );
  }
}
