import 'package:flutter/material.dart';
import 'package:restaurant_app/core/general_widgets/secure_storage_manager.dart';
import 'package:restaurant_app/core/models/cache_user.dart';
import 'package:restaurant_app/core/models/food.dart';
import 'package:restaurant_app/core/models/order.dart';
import 'package:restaurant_app/core/models/order_item.dart';
import 'package:restaurant_app/features/cart/view/cart_view.dart';
import 'package:restaurant_app/features/cart/view_model/create_order_item_view_model.dart';
import 'package:restaurant_app/features/cart/view_model/create_order_view_model.dart';

mixin CartViewMixin on State<CartView> {
  late CreateOrderViewModel createOrderViewModel;
  late CreateOrderItemViewModel createOrderItemViewModel;
  final TextEditingController orderNotesController = TextEditingController();
  final TextEditingController orderCustomerNameController = TextEditingController();
  SecureStorageManager ssm = SecureStorageManager();
  CacheUser? cacheUser;
  ValueNotifier<bool> paymentIsProcessing = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    createOrderViewModel = CreateOrderViewModel(context);
    createOrderItemViewModel = CreateOrderItemViewModel();
    getCacheUser();
  }

  getCacheUser() async {
    cacheUser = await ssm.getUserInfo();
    setState(() {});
  }

  Future<List<OrderItem>> createOrderWithItems(Order order, List<Food> foods) async {
    List<OrderItem> orderItems = []; // OrderItem listesini tanımlayın.

    for (var food in foods) {
      final orderItem = OrderItem(
        id: 0,
        price: food.foodPrice,
        orderId: order.orderId,
        foodName: food.foodName,
        quantity: food.quantity,
      );

      final success = await createOrderItemViewModel.createOrderItem(orderItem);

      if (!success) {
        debugPrint('Ürün eklenirken bir hata oluştu: ${food.foodName}');
        return []; // Eğer bir hata oluşursa boş liste döndürün.
      }

      orderItems.add(orderItem); // Başarılı olan OrderItem'ı listeye ekleyin.
    }

    return orderItems; // Tüm OrderItem nesnelerini döndürün.
  }
}
