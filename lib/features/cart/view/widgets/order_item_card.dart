import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/core/general_widgets/cni_place_holder.dart';
import 'package:restaurant_app/core/models/food.dart';
import 'package:restaurant_app/features/cart/state/cart_bloc.dart';
import 'package:restaurant_app/features/cart/state/cart_event.dart';

class OrderItemCard extends StatelessWidget {
  const OrderItemCard({
    super.key,
    required this.food,
  });

  final Food food;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFFF4F1F8),
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 10,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: food.foodImageUrl,
                    width: 75,
                    height: 70,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const CNIPlaceHolder(),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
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
                  '${food.foodPrice} ₺',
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
                IconButton(
                  icon: Icon(Icons.delete, color: AppColors.appsMainColor),
                  onPressed: () {
                    BlocProvider.of<CartBloc>(context).add(RemoveItemFromCart(food.id));
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
