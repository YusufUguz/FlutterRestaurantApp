import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/models/food.dart';
import 'package:restaurant_app/features/cart/state/cart_event.dart';
import 'package:restaurant_app/features/cart/state/cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<AddItemToCart>((event, emit) {
      final currentState = state;
      if (currentState is CartLoaded) {
        final items = List<Food>.from(currentState.foods);
        final existingItem = items.firstWhere(
          (item) => item.id == event.food.id,
          orElse: () => Food(id: 0,foodName: "",foodIngs: "",foodCategoryId: 0,averageCookingTime: 0,createdAt: DateTime.now(),foodDescription: "",foodImageUrl: "",foodPrice: 0,totalOrders: 0,quantity: 0),
        );

        if (existingItem.id != 0) {
          existingItem.quantity += event.food.quantity;
        } else {
          items.add(event.food);
        }

        emit(CartLoaded(items));
      } else {
        emit(CartLoaded([event.food]));
      }
    });

    on<RemoveItemFromCart>((event, emit) {
      final currentState = state;
      if (currentState is CartLoaded) {
        final items = currentState.foods
            .map((item) {
              if (item.id == event.foodID) {
                // Eğer ürün miktarı 1 ise, listeye eklemeyerek kaldırıyoruz.
                if (item.quantity > 1) {
                  return item.copyWith(quantity: item.quantity - 1);
                } else {
                  return null; // Kaldırılacak öğe
                }
              }
              return item;
            })
            .where((item) => item != null)
            .cast<Food>()
            .toList();

        emit(CartLoaded(items));
      }
    });

    on<ClearCart>((event, emit) {
      emit(CartLoaded([]));
    });
  }
}
