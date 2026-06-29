import 'package:flutter/material.dart';
import 'package:restaurant_app/core/general_widgets/password_textfield.dart';
import 'package:restaurant_app/core/general_widgets/phone_number_textfield.dart';
import 'package:restaurant_app/core/general_widgets/tf_validations.dart';
import 'package:restaurant_app/features/login/view/widgets/login_button.dart';
import 'package:restaurant_app/features/login/view/widgets/login_divider.dart';
import 'package:restaurant_app/features/login/view/widgets/login_register_routing_button.dart';
import 'package:restaurant_app/features/login/view/widgets/login_welcoming.dart';
import 'package:restaurant_app/features/login/view_model/login_view_mixin.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> with LoginViewMixin {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("assets/backgrounds/bg1.jpg"), fit: BoxFit.cover)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 20,
                      children: [
                        LoginWelcoming(),
                        SizedBox(height: 20),
                        PhoneNumberTextfield(phoneNumberController: phoneNumberController),
                        PasswordTextfield(
                          passwordController: passwordController,
                          validator: (value) => validateInput(value ?? "", "password"),
                        ),
                        ValueListenableBuilder(
                            valueListenable: isLoginButtonActive,
                            builder: (context, isLoginButtonActiveValue, child) {
                              return LoginButton(
                                  isLoginButtonActiveValue: isLoginButtonActiveValue,
                                  onPressed: () => loginButtonOnPressed());
                            }),
                        LoginDivider(),
                        /* GoWithoutRegisterButton(), */
                        LoginRegisterRoutingButton(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
