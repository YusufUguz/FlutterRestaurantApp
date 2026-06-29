import 'package:restaurant_app/core/models/food.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoaded extends CartState {
  final List<Food> foods;

  CartLoaded(this.foods);

  double get totalAmount {
    return foods.fold(0, (sum, item) => sum + item.foodPrice * item.quantity);
  }
}
