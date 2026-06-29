import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:restaurant_app/core/models/order.dart';
import 'package:restaurant_app/core/models/order_item.dart';
import 'package:restaurant_app/features/order_details/view/widgets/order_details_card.dart';
import 'package:restaurant_app/features/order_details/view/widgets/order_details_notes_section.dart';
import 'package:restaurant_app/features/order_details/view/widgets/order_infos_title_card.dart';
import 'package:restaurant_app/features/order_details/view/widgets/order_item_card.dart';
import 'package:restaurant_app/features/order_details/view/widgets/order_status_card.dart';
import 'package:restaurant_app/features/order_details/view_model/order_details_view_model.dart';

// ignore: must_be_immutable
class OrderDetailsView extends StatefulWidget {
  OrderDetailsView({super.key, this.order, this.orderItems});

  Order? order;
  List<OrderItem>? orderItems;

  @override
  State<OrderDetailsView> createState() => _OrderDetailsViewState();
}

class _OrderDetailsViewState extends State<OrderDetailsView> {
  late OrderDetailsViewModel orderDetailsViewModel;

  @override
  void initState() {
    super.initState();
    orderDetailsViewModel = OrderDetailsViewModel(context);
    orderDetailsViewModel.getOrderByID(widget.order!.orderId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => orderDetailsViewModel,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Text("Sipariş Detayları"),
          actions: [
            IconButton(
                onPressed: () {
                  orderDetailsViewModel.getOrderByID(widget.order!.orderId);
                },
                icon: Icon(Icons.refresh))
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            spacing: 5,
            children: [
              OrderStatusCard(),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: OrderInfosTitleCard(),
              ),
              Expanded(
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          GridView(
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 1.3,
                                crossAxisSpacing: 8.0,
                                mainAxisSpacing: 8.0),
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            children: [
                              OrderDetailsCard(
                                  order: widget.order,
                                  cardText: "Masa Numarası",
                                  iconPath: "table",
                                  orderspec: widget.order?.tableNumber.toString() ?? ""),
                              OrderDetailsCard(
                                  order: widget.order,
                                  cardText: "Müşteri",
                                  iconPath: "customer2",
                                  orderspec: widget.order?.customerName ?? ""),
                              OrderDetailsCard(
                                  order: widget.order,
                                  cardText: "Ödenen Tutar",
                                  iconPath: "amount",
                                  orderspec: "${widget.order?.totalPrice.toString()} TL"),
                              OrderDetailsCard(
                                order: widget.order,
                                cardText: "Sipariş Tarihi",
                                iconPath: "date",
                                orderspec: DateFormat("dd/MM/yyyy HH:mm").format(
                                  widget.order?.orderDate ?? DateTime.now(),
                                ),
                              ),
                            ],
                          ),
                          ListView.builder(
                            itemCount: widget.orderItems?.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              var food = widget.orderItems![index];
                              return OrderDetailsOrderItemCard(food: food);
                            },
                          ),
                          SizedBox(height: 15),
                          OrderDetailsOrderNotesSection(order: widget.order),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
