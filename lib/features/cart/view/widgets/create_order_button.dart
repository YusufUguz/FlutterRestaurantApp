import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';

// ignore: must_be_immutable
class CreateOrderButton extends StatelessWidget {
  CreateOrderButton({
    super.key,
    required this.paymentIsProcessing,
    required this.onPressed,
  });

  final ValueNotifier<bool> paymentIsProcessing;
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          backgroundColor: AppColors.appsMainColor,
          fixedSize: Size.fromWidth(170)),
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: ValueListenableBuilder(
            valueListenable: paymentIsProcessing,
            builder: (context, paymentIsProcessingValue, child) {
              return paymentIsProcessingValue
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.appsLightColor,
                      ),
                    )
                  : Text(
                      'Ödeme Yap ve\n Siparişi Oluştur',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.appsLightColor),
                    );
            }),
      ),
    );
  }
}
