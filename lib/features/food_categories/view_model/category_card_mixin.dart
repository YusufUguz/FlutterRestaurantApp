import 'package:flutter/material.dart';
import 'package:restaurant_app/features/food_categories/view/widgets/category_card.dart';

mixin CategoryCardMixin on State<CategoryCard> {
  ValueNotifier<bool> isExpanded = ValueNotifier(false);
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this as SingleTickerProviderStateMixin,
      duration: Duration(milliseconds: 300),
    );
    animation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  void toggleExpand() {
    isExpanded.value = !isExpanded.value;
    if (isExpanded.value) {
      animationController.forward();
    } else {
      animationController.reverse();
    }
  }
}
