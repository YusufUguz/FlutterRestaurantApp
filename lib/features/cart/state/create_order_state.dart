import 'package:equatable/equatable.dart';
import 'package:restaurant_app/core/models/order.dart';

abstract class CreateOrderState extends Equatable {
  const CreateOrderState();

  @override
  List<Object> get props => [];
}

class CreateOrderInitialState extends CreateOrderState {}

class CreateOrderLoadingState extends CreateOrderState {}

class CreateOrderLoadedState extends CreateOrderState {
  final Order order;

  const CreateOrderLoadedState({required this.order});

  @override
  List<Object> get props => [order];
}

class CreateOrderErrorState extends CreateOrderState {
  final String errorMessage;

  const CreateOrderErrorState({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
