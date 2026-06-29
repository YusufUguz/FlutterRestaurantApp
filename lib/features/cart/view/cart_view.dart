import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/core/models/order.dart';
import 'package:restaurant_app/core/models/order_item.dart';
import 'package:restaurant_app/features/cart/state/cart_bloc.dart';
import 'package:restaurant_app/features/cart/state/cart_event.dart';
import 'package:restaurant_app/features/cart/state/cart_state.dart';
import 'package:restaurant_app/core/general_widgets/show_custom_snackbar.dart';
import 'package:restaurant_app/features/cart/view/widgets/cart_view_appbar.dart';
import 'package:restaurant_app/features/cart/view/widgets/create_order_button.dart';
import 'package:restaurant_app/features/cart/view/widgets/get_customer_name_and_order_notes_area.dart';
import 'package:restaurant_app/features/cart/view/widgets/order_create_success_dialog.dart';
import 'package:restaurant_app/features/cart/view/widgets/order_item_card.dart';
import 'package:restaurant_app/features/cart/view_model/cart_view_mixin.dart';
import 'package:restaurant_app/features/cart/state/create_order_state.dart';
import 'package:restaurant_app/features/cart/view_model/create_order_view_model.dart';

// ignore: must_be_immutable
class CartView extends StatefulWidget {
  CartView({super.key, required this.tableNumber});

  int tableNumber;

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> with CartViewMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => createOrderViewModel,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CartViewAppbar(),
        body: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state is CartInitial) {
              return Center(
                child: Text(
                  "Sepetinize Ürün Eklemediniz.",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              );
            } else if (state is CartLoaded) {
              return Column(
                children: [
                  state.foods.isEmpty
                      ? Expanded(
                          child: Center(
                              child: Text(
                            'Sepetiniz Boş.',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          )),
                        )
                      : Expanded(
                          child: ListView.builder(
                            itemCount: state.foods.length,
                            itemBuilder: (context, index) {
                              final food = state.foods[index];
                              return OrderItemCard(food: food);
                            },
                          ),
                        ),
                  GetCustomerNameAndOrderNotesArea(
                      cacheUser: cacheUser,
                      orderCustomerNameController: orderCustomerNameController,
                      orderNotesController: orderNotesController),
                  Divider(),
                  Container(
                    decoration: BoxDecoration(color: AppColors.appsLightColor),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Toplam Tutar\n${state.totalAmount} ₺',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          BlocBuilder<CreateOrderViewModel, CreateOrderState>(
                              builder: (context, createOrderState) {
                            return createOrderState is CreateOrderLoadingState
                                ? Center(
                                    child: CircularProgressIndicator(color: AppColors.appsMainColor),
                                  )
                                : CreateOrderButton(
                                    paymentIsProcessing: paymentIsProcessing,
                                    onPressed: () async {
                                      if (state.totalAmount == 0) {
                                        showCustomSnackBar(
                                            context, "Sepetiniz Boş!", AppColors.appsMainColor);
                                      } else {
                                        paymentIsProcessing.value = true;

                                        Order orderModel = Order(
                                          orderId: 0,
                                          tableNumber: widget.tableNumber,
                                          orderStatus: 1, //sipariş alındı
                                          customerId: cacheUser?.userID ?? 0,
                                          customerName:
                                              cacheUser?.fullName ?? orderCustomerNameController.text,
                                          totalPrice: state.totalAmount.toInt(),
                                          orderNotes: orderNotesController.text,
                                          orderDate: DateTime.now(),
                                        );

                                        await createOrderViewModel
                                            .makePayment(state.totalAmount.toInt() * 100)
                                            .then((value) {
                                          paymentIsProcessing.value = false;
                                          if (value) {
                                            createOrderViewModel
                                                .createOrder(orderModel)
                                                .then((createOrderValue) async {
                                              if (context.mounted) {
                                                final createOrderState =
                                                    context.read<CreateOrderViewModel>().state;

                                                if (createOrderState is CreateOrderLoadedState) {
                                                  BlocProvider.of<CartBloc>(context).add(ClearCart());
                                                  final List<OrderItem> orderItems =
                                                      await createOrderWithItems(
                                                          createOrderState.order, state.foods);

                                                  if (orderItems.isNotEmpty && context.mounted) {
                                                    await OrderCreateSuccessDialog(context, createOrderState,
                                                        createOrderState.order, orderItems);
                                                    orderCustomerNameController.clear();
                                                    orderNotesController.clear();
                                                  } else {
                                                    debugPrint("Ürünüler eklenirken sorun oluştu.");
                                                  }
                                                } else if (createOrderState is CreateOrderErrorState) {
                                                  debugPrint(createOrderState.errorMessage);
                                                }
                                              }
                                            });
                                          } else {
                                            debugPrint("ödeme tamamlanamadı.");
                                            throw Exception("Ödeme tamamlanamadı.");
                                          }
                                        });
                                        paymentIsProcessing.value = false;
                                      }
                                    },
                                  );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}

/*
TEST KARTI
NUMBER : 4242 4242 4242 4242
EXPIRE DATE : 12/34
CVV : 567
*/
