import 'package:flutter/material.dart';

void showCustomSnackBar(BuildContext context, String message, Color color) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Container(
        height: 25,
        alignment: Alignment.center,
        child: Text(
          message,
          style: const TextStyle(fontSize: 18),
        ),
      ),
      backgroundColor: color,
      duration: const Duration(milliseconds: 1500),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 117.5),
    ),
  );
}
