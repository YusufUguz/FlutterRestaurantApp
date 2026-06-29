import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/features/cart/view/cart_view.dart';

class GeneralAppBar extends StatefulWidget implements PreferredSizeWidget {
  const GeneralAppBar({super.key, required this.title, required this.tableNumber});

  final String title;
  final int tableNumber;

  @override
  State<GeneralAppBar> createState() => _GeneralAppBarState();

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _GeneralAppBarState extends State<GeneralAppBar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.appsMainColor,
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return CartView(tableNumber: widget.tableNumber);
            }));
          },
          icon: Icon(
            Icons.shopping_cart,
            color: AppColors.appsLightColor,
          ),
        ),
        IconButton(
          icon: Icon(
            Icons.menu,
            color: AppColors.appsLightColor,
          ),
          onPressed: () {
            Scaffold.of(context).openEndDrawer(); // Open the drawer
          },
        ),
      ],
      title: Text(
        widget.title,
        style: TextStyle(color: AppColors.appsLightColor),
      ),
    );
  }
}
