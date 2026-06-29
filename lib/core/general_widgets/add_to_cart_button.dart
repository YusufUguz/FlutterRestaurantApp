import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/models/food.dart';
import 'package:restaurant_app/features/cart/state/cart_bloc.dart';
import 'package:restaurant_app/features/cart/state/cart_event.dart';

// ignore: must_be_immutable
class AddToCartButton extends StatelessWidget {
  AddToCartButton({super.key, required this.food});

  Food food;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        BlocProvider.of<CartBloc>(context).add(
          AddItemToCart(
            food,
          ),
        );
      },
      icon: Icon(
        Icons.add_box_rounded,
        size: 25,
      ),
    );
  }
}
