import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/features/category_foods/view/category_foods_view.dart';
import 'package:restaurant_app/features/food_categories/view/widgets/black_filter_container.dart';
import 'package:restaurant_app/features/food_categories/view/widgets/expanded_category_foods_item.dart';
import 'package:restaurant_app/features/food_categories/view_model/category_card_mixin.dart';
import 'package:restaurant_app/features/food_categories/view_model/food_categories_state.dart';
import 'package:restaurant_app/features/food_categories/view_model/food_categories_view_model.dart';

// ignore: must_be_immutable
class CategoryCard extends StatefulWidget {
  CategoryCard(
      {super.key,
      required this.categoryName,
      required this.categoryID,
      required this.imageName,
      required this.restaurantName,
      required this.tableNumber});

  int categoryID;
  String imageName;
  String categoryName;
  String restaurantName;
  int tableNumber;

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> with SingleTickerProviderStateMixin, CategoryCardMixin {
  late FoodCategoriesViewModel foodCategoriesViewModel;

  @override
  void initState() {
    super.initState();
    foodCategoriesViewModel = FoodCategoriesViewModel(context);
    getFoodsByCategory();
  }

  getFoodsByCategory() async {
    await foodCategoriesViewModel.getExpandedFoodsByCategory(widget.categoryID);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => foodCategoriesViewModel,
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return CategoryFoodsView(
                    categoryName: widget.categoryName,
                    restaurantName: widget.restaurantName,
                    tableNumber: widget.tableNumber,categoryID: widget.categoryID);
              }));
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage(
                        "assets/images/food_categories/${widget.imageName}.jpg",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                BlackFilterContainer(),
                Center(
                  child: Text(
                    widget.categoryName,
                    style: TextStyle(fontSize: 25, color: AppColors.appsLightColor),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: toggleExpand,
                    child: ValueListenableBuilder(
                        valueListenable: isExpanded,
                        builder: (context, isExpandedValue, child) {
                          return Icon(
                            isExpandedValue ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                            color: AppColors.appsLightColor,
                            size: 40,
                          );
                        }),
                  ),
                ),
              ],
            ),
          ),
          SizeTransition(
            sizeFactor: animation,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 241, 241, 241),
                borderRadius: BorderRadius.circular(10),
              ),
              child: BlocBuilder<FoodCategoriesViewModel, ExpandedFoodsByCategoryState>(
                  builder: (context, state) {
                if (state is ExpandedFoodsByCategoryLoadingState) {
                  return Center(child: CircularProgressIndicator(color: AppColors.appsMainColor));
                } else if (state is ExpandedFoodsByCategoryErrorState) {
                  return Center(child: Text(state.errorMessage));
                } else if (state is ExpandedFoodsByCategoryLoadedState) {
                  return Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Text(
                          "En Çok Tercih Edilenler",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          itemCount: state.foods.isEmpty ? 0 : 2,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            var food = state.foods[index];
                            return ExpandedCategoryFoodsItem(
                              food: food,
                            );
                          },
                        ),
                      ],
                    ),
                  );
                } else {
                  return SizedBox.shrink();
                }
              }),
            ),
          ),
        ],
      ),
    );
  }
}
