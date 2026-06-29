import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/constants/api_constants.dart';
import 'package:restaurant_app/core/models/food.dart';
import 'package:restaurant_app/features/food_categories/view_model/food_categories_state.dart';
import 'package:http/http.dart' as http;

class FoodCategoriesViewModel extends Cubit<ExpandedFoodsByCategoryState> {
  FoodCategoriesViewModel(this.context) : super(ExpandedFoodsByCategoryInitialState());
  BuildContext context;

  Future<void> getExpandedFoodsByCategory(int categoryID) async {
    emit(ExpandedFoodsByCategoryLoadingState());
    final apiURL = Uri.parse(
        "${ApiConstants.apiBaseURL}${ApiConstants.getcommonorderedfoodsbycategory}?categoryID=$categoryID");

    try {
      final response = await http.get(apiURL).timeout(Duration(minutes: 1));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        List<Food> foods = data.map((json) => Food.fromJson(json)).toList();
        emit(ExpandedFoodsByCategoryLoadedState(foods: foods));
      } else {
        if (response.statusCode == 404 && response.body == "Kategori ile eşleşen yemek bulunmamaktadır.") {
          emit(
              ExpandedFoodsByCategoryErrorState(errorMessage: "Kategori ile eşleşen yemek bulunmamaktadır."));
        } else {
          emit(ExpandedFoodsByCategoryErrorState(errorMessage: "İstek başarısız : ${response.statusCode}"));
        }
      }
    } on TimeoutException {
      emit(ExpandedFoodsByCategoryErrorState(
          errorMessage: "İstek zaman aşımına uğradı,internet bağlantınızı kontrol edip tekrar deneyiniz."));
    } catch (e) {
      emit(ExpandedFoodsByCategoryErrorState(
          errorMessage: "Yemek listesi alınırken bir sorun oluştu . ${e.toString()}"));
    }
  }
}
