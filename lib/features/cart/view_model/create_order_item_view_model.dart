import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:restaurant_app/core/constants/api_constants.dart';
import 'package:restaurant_app/core/models/order_item.dart';

class CreateOrderItemViewModel {
  Future<bool> createOrderItem(OrderItem orderItem) async {
    final apiURL = Uri.parse("${ApiConstants.apiBaseURL}${ApiConstants.createorderitem}");
    final response = await http.post(
      apiURL,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(orderItem.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      debugPrint('Error: ${response.body}');
      return false;
    }
  }
}
