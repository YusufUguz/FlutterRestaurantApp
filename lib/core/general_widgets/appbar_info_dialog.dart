import 'package:flutter/material.dart';

Future<dynamic> showInfoDialog(BuildContext context, String restaurantName, int tableNumber) {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("QR Kod Bilgileri"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Text("Restorant Adı : $restaurantName"), Text("Masa Numarası : $tableNumber")],
        ),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Kapat"))
        ],
      );
    },
  );
}
