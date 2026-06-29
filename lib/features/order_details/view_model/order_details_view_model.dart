import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/constants/api_constants.dart';
import 'package:restaurant_app/core/models/order.dart';
import 'package:restaurant_app/features/order_details/view_model/order_details_state.dart';
import 'package:http/http.dart' as http;

class OrderDetailsViewModel extends Cubit<OrderDetailsState> {
  OrderDetailsViewModel(this.context) : super(OrderDetailsInitialState());
  BuildContext context;

  Future<void> getOrderByID(int orderID) async {
    emit(OrderDetailsLoadingState());
    final apiURL = Uri.parse("${ApiConstants.apiBaseURL}${ApiConstants.getorderbyid}?ID=$orderID");

    try {
      final response = await http.get(apiURL);

      if (response.statusCode == 200) {
        emit(OrderDetailsLoadedState(order: Order.fromJson(jsonDecode(response.body))));
      } else {
        emit(OrderDetailsErrorState(errorMessage: "İstek Başarısız : ${response.statusCode}"));
      }
    } catch (e) {
      debugPrint(e.toString());
      emit(OrderDetailsErrorState(errorMessage: "Sipariş verisi alınırken bir hata oluştu."));
    }
  }
}
