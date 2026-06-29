import 'package:equatable/equatable.dart';
import 'package:restaurant_app/core/models/order.dart';

abstract class OrderDetailsState extends Equatable {
  const OrderDetailsState();

  @override
  List<Object> get props => [];
}

class OrderDetailsInitialState extends OrderDetailsState {}

class OrderDetailsLoadingState extends OrderDetailsState {}

class OrderDetailsLoadedState extends OrderDetailsState {
  final Order order;

  const OrderDetailsLoadedState({required this.order});

  @override
  List<Object> get props => [order];
}

class OrderDetailsErrorState extends OrderDetailsState {
  final String errorMessage;

  const OrderDetailsErrorState({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
