import 'package:equatable/equatable.dart';
import 'package:restaurant_app/core/models/food.dart';

abstract class ExpandedFoodsByCategoryState extends Equatable {
  const ExpandedFoodsByCategoryState();

  @override
  List<Object> get props => [];
}

class ExpandedFoodsByCategoryInitialState extends ExpandedFoodsByCategoryState {}

class ExpandedFoodsByCategoryLoadingState extends ExpandedFoodsByCategoryState {}

class ExpandedFoodsByCategoryLoadedState extends ExpandedFoodsByCategoryState {
  final List<Food> foods;

  const ExpandedFoodsByCategoryLoadedState({required this.foods});

  @override
  List<Object> get props => [foods];
}

class ExpandedFoodsByCategoryErrorState extends ExpandedFoodsByCategoryState {
  final String errorMessage;

  const ExpandedFoodsByCategoryErrorState({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
