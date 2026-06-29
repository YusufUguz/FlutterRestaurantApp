import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:restaurant_app/core/constants/api_constants.dart';
import 'package:restaurant_app/core/models/order.dart';
import 'package:restaurant_app/features/cart/state/create_order_state.dart';
import 'package:http/http.dart' as http;

class CreateOrderViewModel extends Cubit<CreateOrderState> {
  CreateOrderViewModel(this.context) : super(CreateOrderInitialState());
  BuildContext context;

  Future<void> createOrder(Order order) async {
    emit(CreateOrderLoadingState());
    final ApiURL = Uri.parse("${ApiConstants.apiBaseURL}${ApiConstants.createorder}");

    try {
      final response = await http.post(ApiURL,
          headers: {
            "Content-Type": "application/json",
          },
          body: jsonEncode(order.toJson()));

      if (response.statusCode == 200 || response.statusCode == 201) {
        emit(CreateOrderLoadedState(order: Order.fromJson(jsonDecode(response.body))));
      } else {
        emit(CreateOrderErrorState(
            errorMessage: "İstek başarısız : ${response.statusCode} - ${response.reasonPhrase}"));
      }
    } catch (e) {
      emit(CreateOrderErrorState(errorMessage: "Sipariş oluşturulurken bir sorun oluştu : ${e.toString()}"));
    }
  }

  Future<String> createPaymentIntent(int amount, String currency) async {
    final url = Uri.parse('${ApiConstants.apiBaseURL}${ApiConstants.apipaymentintent}');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'amount': amount, // Örneğin: 5000 (50.00 TL)
        'currency': currency, // "try"
      }),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['clientSecret'];
    } else {
      throw Exception('Ödeme oluşturulamadı: ${response.body}');
    }
  }

  Future<bool> makePayment(int amount) async {
    debugPrint("makepayment çalıştı");
    try {
      // PaymentIntent oluştur
      final clientSecret = await createPaymentIntent(amount, 'try');
      debugPrint(clientSecret);

      // Ödeme sayfasını başlat
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Restoran Uygulaması',
        ),
      );

      // Ödeme sayfasını göster
      await Stripe.instance.presentPaymentSheet();

      debugPrint("Ödeme başarıyla tamamlandı.");
      return true;
    } catch (e, stackTrace) {
      debugPrint("Ödeme sırasında hata oluştu: ${e.toString()} - ${stackTrace.toString()}");
      return false;
    }
  }
}
