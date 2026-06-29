import 'package:restaurant_app/core/models/food.dart';

abstract class CartEvent {}

class AddItemToCart extends CartEvent {
  final Food food;

  AddItemToCart(this.food);
}

class RemoveItemFromCart extends CartEvent {
  final int foodID;

  RemoveItemFromCart(this.foodID);
}

class ClearCart extends CartEvent {}
