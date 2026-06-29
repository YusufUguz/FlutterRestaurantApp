import 'dart:convert';

Order orderFromJson(String str) => Order.fromJson(json.decode(str));

String orderToJson(Order data) => json.encode(data.toJson());

class Order {
  int orderId;
  int tableNumber;
  int orderStatus;
  int customerId;
  String customerName;
  int totalPrice;
  String orderNotes;
  DateTime orderDate;

  Order({
    required this.orderId,
    required this.tableNumber,
    required this.orderStatus,
    required this.customerId,
    required this.customerName,
    required this.totalPrice,
    required this.orderNotes,
    required this.orderDate,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        orderId: json["orderID"],
        tableNumber: json["tableNumber"],
        orderStatus: json["orderStatus"],
        customerId: json["customerID"],
        customerName: json["customerName"],
        totalPrice: json["totalPrice"],
        orderNotes: json["orderNotes"],
        orderDate: DateTime.parse(json["orderDate"]),
      );

  Map<String, dynamic> toJson() => {
        "orderID": orderId,
        "tableNumber": tableNumber,
        "orderStatus": orderStatus,
        "customerID": customerId,
        "customerName": customerName,
        "totalPrice": totalPrice,
        "orderNotes": orderNotes,
        "orderDate": orderDate.toIso8601String(),
      };
}
