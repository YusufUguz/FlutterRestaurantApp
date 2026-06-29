import 'package:flutter/material.dart';
import 'package:restaurant_app/core/general_widgets/general_appbar.dart';
import 'package:restaurant_app/core/general_widgets/general_drawer.dart';
import 'package:restaurant_app/features/food_categories/view/widgets/category_card.dart';

// ignore: must_be_immutable
class FoodCategoriesView extends StatelessWidget {
  FoodCategoriesView({super.key, this.restaurantName, this.tableNumber});

  String? restaurantName;
  int? tableNumber;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: GeneralDrawer(restaurantName: restaurantName ?? "", tableNumber: tableNumber ?? 0),
      appBar: GeneralAppBar(title: "Yemek Çeşitleri", tableNumber: tableNumber ?? 0),
      body: Center(
          child: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 15,
            children: [
              CategoryCard(
                categoryName: "Hazır Menüler",
                imageName: "kategoriler_hazirmenu",
                restaurantName: restaurantName ?? "",
                tableNumber: tableNumber ?? 0,
                categoryID: 1,
              ),
              CategoryCard(
                categoryName: "Çorbalar",
                imageName: "kategoriler_corba",
                restaurantName: restaurantName ?? "",
                tableNumber: tableNumber ?? 0,
                categoryID: 3,
              ),
              CategoryCard(
                categoryName: "Et/Tavuk Yemekleri",
                imageName: "kategoriler_ettavuk",
                restaurantName: restaurantName ?? "",
                tableNumber: tableNumber ?? 0,
                categoryID: 4,
              ),
              CategoryCard(
                categoryName: "Yan Ürünler",
                imageName: "kategoriler_yanurunler",
                restaurantName: restaurantName ?? "",
                tableNumber: tableNumber ?? 0,
                categoryID: 5,
              ),
              CategoryCard(
                categoryName: "Makarna",
                imageName: "kategoriler_makarna",
                restaurantName: restaurantName ?? "",
                tableNumber: tableNumber ?? 0,
                categoryID: 6,
              ),
              CategoryCard(
                categoryName: "Vejeteryan",
                imageName: "kategoriler_sebze",
                restaurantName: restaurantName ?? "",
                tableNumber: tableNumber ?? 0,
                categoryID: 7,
              ),
              CategoryCard(
                categoryName: "İçecekler",
                imageName: "kategoriler_icecek",
                restaurantName: restaurantName ?? "",
                tableNumber: tableNumber ?? 0,
                categoryID: 9,
              ),
              CategoryCard(
                categoryName: "Salata",
                imageName: "kategoriler_salata",
                restaurantName: restaurantName ?? "",
                tableNumber: tableNumber ?? 0,
                categoryID: 11,
              ),
              CategoryCard(
                categoryName: "Tatlı",
                imageName: "kategoriler_tatli",
                restaurantName: restaurantName ?? "",
                tableNumber: tableNumber ?? 0,
                categoryID: 12,
              ),
            ],
          ),
        ),
      )),
    );
  }
}
