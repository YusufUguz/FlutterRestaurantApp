import 'package:flutter/material.dart';
import 'package:restaurant_app/core/general_widgets/password_textfield.dart';
import 'package:restaurant_app/core/general_widgets/phone_number_textfield.dart';
import 'package:restaurant_app/core/general_widgets/tf_validations.dart';
import 'package:restaurant_app/core/models/register_model.dart';
import 'package:restaurant_app/features/register/view/widgets/go_back_login_button.dart';
import 'package:restaurant_app/features/register/view/widgets/name_surname_textfield.dart';
import 'package:restaurant_app/features/register/view/widgets/register_button.dart';
import 'package:restaurant_app/features/register/view/widgets/register_welcoming.dart';
import 'package:restaurant_app/features/register/view_model/register_view_mixin.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> with RegisterViewMixin {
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
                        RegisterWelcoming(),
                        NameSurnameTextfield(passwordController: nameSurnameController),
                        PhoneNumberTextfield(phoneNumberController: phoneNumberController),
                        PasswordTextfield(
                          passwordController: passwordController,
                          validator: (value) => validateInput(value ?? "", "password"),
                        ),
                        PasswordTextfield(
                          passwordController: passwordAgainController,
                          isAgain: true,
                          validator: (value) => isAgainValidation(value),
                        ),
                        ValueListenableBuilder(
                            valueListenable: registerButtonIsActive,
                            builder: (context, registerButtonIsActiveValue, child) {
                              return RegisterButton(
                                registerButtonIsActiveValue: registerButtonIsActiveValue,
                                onPressed: () => registerButtonOnPressed(RegisterModel(
                                    fullName: nameSurnameController.text,
                                    email: emailController.text,
                                    password: passwordAgainController.text,
                                    phoneNumber: phoneNumberController.text)),
                              );
                            }),
                        GoBackLoginButton(),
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

  String? isAgainValidation(value) {
    if (passwordAgainController.text == "") {
      return "Boş Bırakılamaz!";
    } else if (passwordAgainController.text != passwordController.text) {
      return "Şifreler uyuşmuyor.";
    } else {
      return null;
    }
  }
}
