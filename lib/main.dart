import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:restaurant_app/core/constants/api_constants.dart';
import 'package:restaurant_app/core/constants/app_themes/app_bar_theme_widget.dart';
import 'package:restaurant_app/features/cart/state/cart_bloc.dart';
import 'package:restaurant_app/features/splash/splash_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = ApiConstants.paymentPublishableKey;
  runApp(RestaurantApp());
}

class RestaurantApp extends StatelessWidget {
  const RestaurantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => CartBloc(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(appBarTheme: AppBarThemeWidget()),
          home: SplashView(),
        ));
  }
}
