import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/constants/api_constants.dart';
import 'package:restaurant_app/core/models/food.dart';
import 'package:restaurant_app/features/category_foods/view_model/category_foods_state.dart';
import 'package:http/http.dart' as http;

class CategoryFoodsViewModel extends Cubit<CategoryFoodsState> {
  CategoryFoodsViewModel(this.context) : super(CategoryFoodsInitialState());
  BuildContext context;

  Future<void> getCategoryFoods(int categoryID) async {
    emit(CategoryFoodsLoadingState());
    final apiURL =
        Uri.parse("${ApiConstants.apiBaseURL}${ApiConstants.getfoodsbycategory}?categoryID=$categoryID");

    try {
      final response = await http.get(apiURL).timeout(
            Duration(minutes: 1),
          );

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        List<Food> foods = data.map((json) => Food.fromJson(json)).toList();
        emit(CategoryFoodsLoadedState(foods: foods));
      } else {
        if (response.statusCode == 404 && response.body == "Kategori ile eşleşen yemek bulunmamaktadır.") {
          emit(CategoryFoodsErrorState(errorMessage: "Kategori ile eşleşen yemek bulunmamaktadır."));
        } else {
          emit(CategoryFoodsErrorState(errorMessage: "İstek başarısız : ${response.statusCode}"));
        }
      }
    } on TimeoutException {
      emit(CategoryFoodsErrorState(
          errorMessage: "İstek zaman aşımına uğradı,internet bağlantınızı kontrol edip tekrar deneyiniz."));
    } catch (e) {
      emit(CategoryFoodsErrorState(errorMessage: "Yemekler çekilirken hata oluştu : ${e.toString()}"));
    }
  }
}
