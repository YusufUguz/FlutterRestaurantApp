import 'dart:convert';

List<Food> foodFromJson(String str) => List<Food>.from(json.decode(str).map((x) => Food.fromJson(x)));

String foodToJson(List<Food> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Food {
  int id;
  String foodName;
  String foodDescription;
  int foodCategoryId;
  int foodPrice;
  String foodIngs;
  String foodImageUrl;
  int totalOrders;
  int averageCookingTime;
  DateTime createdAt;
  int quantity;

  Food({
    required this.id,
    required this.foodName,
    required this.foodDescription,
    required this.foodCategoryId,
    required this.foodPrice,
    required this.foodIngs,
    required this.foodImageUrl,
    required this.totalOrders,
    required this.averageCookingTime,
    required this.createdAt,
    this.quantity = 1,
  });

  factory Food.fromJson(Map<String, dynamic> json) => Food(
        id: json["id"],
        foodName: json["foodName"],
        foodDescription: json["foodDescription"],
        foodCategoryId: json["foodCategoryID"],
        foodPrice: json["foodPrice"],
        foodIngs: json["foodIngs"],
        foodImageUrl: json["foodImageURL"],
        totalOrders: json["totalOrders"],
        averageCookingTime: json["averageCookingTime"],
        createdAt: DateTime.parse(json["createdAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "foodName": foodName,
        "foodDescription": foodDescription,
        "foodCategoryID": foodCategoryId,
        "foodPrice": foodPrice,
        "foodIngs": foodIngs,
        "foodImageURL": foodImageUrl,
        "totalOrders": totalOrders,
        "averageCookingTime": averageCookingTime,
        "createdAt": createdAt.toIso8601String(),
      };

  Food copyWith({
    int? id,
    String? foodName,
    String? foodDescription,
    int? foodCategoryId,
    int? foodPrice,
    String? foodIngs,
    String? foodImageUrl,
    int? totalOrders,
    int? averageCookingTime,
    DateTime? createdAt,
    int? quantity,
  }) {
    return Food(
      id: id ?? this.id,
      foodName: foodName ?? this.foodName,
      foodDescription: foodDescription ?? this.foodDescription,
      foodCategoryId: foodCategoryId ?? this.foodCategoryId,
      foodPrice: foodPrice ?? this.foodPrice,
      foodIngs: foodIngs ?? this.foodIngs,
      foodImageUrl: foodImageUrl ?? this.foodImageUrl,
      totalOrders: totalOrders ?? this.totalOrders,
      averageCookingTime: averageCookingTime ?? this.averageCookingTime,
      createdAt: createdAt ?? this.createdAt,
      quantity: quantity ?? this.quantity,
    );
  }
}
