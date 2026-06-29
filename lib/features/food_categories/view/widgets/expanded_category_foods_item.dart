import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_app/core/general_widgets/add_to_cart_button.dart';
import 'package:restaurant_app/core/general_widgets/cni_place_holder.dart';
import 'package:restaurant_app/core/models/food.dart';

// ignore: must_be_immutable
class ExpandedCategoryFoodsItem extends StatelessWidget {
  ExpandedCategoryFoodsItem({super.key, required this.food});

  Food food;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: food.foodImageUrl,
                  width: 70,
                  height: 50,
                  placeholder: (context, url) => const CNIPlaceHolder(),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
              SizedBox(width: 8),
              SizedBox(width: 120, child: Text(food.foodName)),
            ],
          ),
          Row(
            children: [
              Text("${food.foodPrice} ₺"),
              AddToCartButton(
                food: food,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
