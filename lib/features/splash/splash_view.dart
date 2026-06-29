import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/core/general_widgets/secure_storage_manager.dart';
import 'package:restaurant_app/core/models/cache_user.dart';
import 'package:restaurant_app/features/food_categories/view/food_categories_view.dart';
import 'package:restaurant_app/features/login/view/login_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  StreamSubscription<Uri>? _linkSubscription;
  ValueNotifier<CacheUser?> cacheUser = ValueNotifier(null);
  SecureStorageManager ssm = SecureStorageManager();
  ValueNotifier<bool> isQRScanned = ValueNotifier(false);
  late AppLinks _appLinks;

  @override
  void initState() {
    super.initState();

    getCacheUser().then((value) {
      navigateLoginOrFoodCategories();
    });
  }

  navigateLoginOrFoodCategories() {
    initDeepLinks().then((value) {
      final user = cacheUser.value;
      debugPrint(user?.toJsonString());
      debugPrint(isQRScanned.value.toString());
      if (isQRScanned.value) {
        debugPrint("qr okutuldu");
      } else {
        debugPrint("qr okutulmadı");
        if (user == null && mounted) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => LoginView()));
        } else {
          if (mounted) Navigator.push(context, MaterialPageRoute(builder: (context) => FoodCategoriesView()));
        }
      }
    });
  }

  Future<void> getCacheUser() async {
    cacheUser.value = await ssm.getUserInfo();
    if (cacheUser.value == null) {
      debugPrint('No user found in cache.');
    } else {
      debugPrint(cacheUser.value?.toJsonString());
    }
  }

  Future<void> initDeepLinks() async {
    _appLinks = AppLinks();

    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      debugPrint('onAppLink: $uri');
      openAppLink(uri);
    });
  }

  void openAppLink(Uri uri) {
    if (uri.host == 'menu') {
      isQRScanned.value = true;
      String? restaurant = uri.queryParameters['restaurant'];
      String? tableNumber = uri.queryParameters['tableNumber'];
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FoodCategoriesView(
            restaurantName: restaurant,
            tableNumber: int.tryParse(tableNumber ?? ''),
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _linkSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(color: AppColors.appsMainColor),
      ),
    );
  }
}
