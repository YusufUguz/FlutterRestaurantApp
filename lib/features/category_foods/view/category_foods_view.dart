import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/core/general_widgets/add_to_cart_button.dart';
import 'package:restaurant_app/core/general_widgets/cni_place_holder.dart';
import 'package:restaurant_app/core/general_widgets/general_appbar.dart';
import 'package:restaurant_app/core/general_widgets/general_drawer.dart';
import 'package:restaurant_app/features/category_foods/view_model/category_foods_state.dart';
import 'package:restaurant_app/features/category_foods/view_model/category_foods_view_model.dart';

// ignore: must_be_immutable
class CategoryFoodsView extends StatefulWidget {
  CategoryFoodsView({
    super.key,
    required this.categoryID,
    required this.categoryName,
    required this.restaurantName,
    required this.tableNumber,
  });

  int categoryID;
  String categoryName;
  String restaurantName;
  int tableNumber;

  @override
  State<CategoryFoodsView> createState() => _CategoryFoodsViewState();
}

class _CategoryFoodsViewState extends State<CategoryFoodsView> {
  late CategoryFoodsViewModel categoryFoodsViewModel;

  @override
  void initState() {
    super.initState();
    categoryFoodsViewModel = CategoryFoodsViewModel(context);
    getCategoryFoods();
  }

  getCategoryFoods() async {
    await categoryFoodsViewModel.getCategoryFoods(widget.categoryID);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => categoryFoodsViewModel,
      child: Scaffold(
        backgroundColor: AppColors.appsLightColor,
        endDrawer: GeneralDrawer(restaurantName: widget.restaurantName, tableNumber: widget.tableNumber),
        appBar: GeneralAppBar(title: widget.categoryName, tableNumber: widget.tableNumber),
        body: BlocBuilder<CategoryFoodsViewModel, CategoryFoodsState>(builder: (context, state) {
          if (state is CategoryFoodsLoadingState) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.appsMainColor,
              ),
            );
          } else if (state is CategoryFoodsErrorState) {
            return Center(
                child: Text(
              state.errorMessage,
              style: TextStyle(fontSize: 18),
            ));
          } else if (state is CategoryFoodsLoadedState) {
            return ListView.builder(
              padding: EdgeInsets.all(10),
              shrinkWrap: true,
              itemCount: state.foods.isEmpty ? 0 : state.foods.length,
              itemBuilder: (context, index) {
                var food = state.foods[index];
                return SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Container(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        spacing: 5,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: CachedNetworkImage(
                              imageUrl: food.foodImageUrl,
                              width: 85,
                              height: 65,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => const CNIPlaceHolder(),
                              errorWidget: (context, url, error) => const Icon(Icons.error),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (food.foodName),
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              SizedBox(
                                width: 160,
                                child: Text(
                                  food.foodIngs,
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${food.foodPrice} ₺",
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              AddToCartButton(
                                food: food,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          } else {
            return SizedBox.shrink();
          }
        }),
      ),
    );
  }
}
