import 'package:equatable/equatable.dart';
import 'package:restaurant_app/core/models/food.dart';

abstract class CategoryFoodsState extends Equatable {
  const CategoryFoodsState();

  @override
  List<Object> get props => [];
}

class CategoryFoodsInitialState extends CategoryFoodsState {}

class CategoryFoodsLoadingState extends CategoryFoodsState {}

class CategoryFoodsLoadedState extends CategoryFoodsState {
  final List<Food> foods;

  const CategoryFoodsLoadedState({required this.foods});

  @override
  List<Object> get props => [foods];
}

class CategoryFoodsErrorState extends CategoryFoodsState {
  final String errorMessage;

  const CategoryFoodsErrorState({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
