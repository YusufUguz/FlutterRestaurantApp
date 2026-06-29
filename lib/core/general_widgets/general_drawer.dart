import 'package:flutter/material.dart';
import 'package:restaurant_app/core/constants/app_colors.dart';
import 'package:restaurant_app/core/general_widgets/appbar_info_dialog.dart';
import 'package:restaurant_app/core/general_widgets/secure_storage_manager.dart';
import 'package:restaurant_app/core/general_widgets/sign_out_button_onpressed.dart';
import 'package:restaurant_app/features/login/view/login_view.dart';

class GeneralDrawer extends StatefulWidget {
  const GeneralDrawer({super.key, required this.restaurantName, required this.tableNumber});

  final String restaurantName;
  final int tableNumber;

  @override
  State<GeneralDrawer> createState() => _GeneralDrawerState();
}

class _GeneralDrawerState extends State<GeneralDrawer> {
  SecureStorageManager ssm = SecureStorageManager();
  bool? _isLoggedIn;

  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    // Token üzerinden giriş kontrolü
    bool hasToken = await ssm.controlToken();

    // Kullanıcı ID üzerinden giriş kontrolü
    int? userID = await ssm.getUserID();

    // Kullanıcı giriş yapmışsa `true`, yapmamışsa `false`
    setState(() {
      _isLoggedIn = hasToken || userID != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: AppColors.appsMainColor,
              ),
              child: Center(
                  child: Text(
                "RESTAURANT APP",
                style: TextStyle(color: AppColors.appsLightColor, fontWeight: FontWeight.bold),
              )),
            ),
            ListTile(
              leading: Icon(
                Icons.restaurant,
                color: AppColors.appsMainColor,
              ),
              title: Text("Restoran ve Masa Bilgisi"),
              onTap: () {
                showInfoDialog(context, widget.restaurantName, widget.tableNumber);
              },
            ),
            ListTile(
              leading: _isLoggedIn ?? false
                  ? Icon(
                      Icons.logout,
                      color: AppColors.appsMainColor,
                    )
                  : Icon(
                      Icons.login,
                      color: AppColors.appsMainColor,
                    ),
              title: _isLoggedIn ?? false ? Text("Çıkış Yap ") : Text("Daha İyi Deneyim İçin Giriş Yap"),
              onTap: () {
                if (_isLoggedIn ?? false) {
                  signOutButtonOnPressed(context);
                } else {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return LoginView();
                  }));
                }
              },
            ),
            ListTile(
              leading: Icon(Icons.receipt, color: AppColors.appsMainColor),
              title: Text("Sipariş Takibi"),
            ),
            ListTile(
              leading: Icon(Icons.person, color: AppColors.appsMainColor),
              title: Text("Profil"),
            ),
            ListTile(
              leading: Icon(Icons.perm_device_information, color: AppColors.appsMainColor),
              title: Text("Uygulama Bilgisi"),
            ),
            ListTile(
              leading: Icon(Icons.info, color: AppColors.appsMainColor),
              title: Text("Hakkımızda"),
            ),
          ],
        ),
      ),
    );
  }
}
