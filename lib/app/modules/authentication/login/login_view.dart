import 'package:cixcent_assignment/app/modules/authentication/login/login_controller.dart';
import 'package:cixcent_assignment/app/widgets/custom_button.dart';
import 'package:cixcent_assignment/app/widgets/custom_scaffold.dart';
import 'package:cixcent_assignment/app/widgets/custom_text.dart';
import 'package:cixcent_assignment/app/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      init: LoginController(),
      builder: (LoginController controller) {
        return CustomScaffold(
          showAppBar: false,
          title: "Jewellers",
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Form(
                key: controller.formKey,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  margin: EdgeInsetsGeometry.all(2),
                  padding: EdgeInsetsGeometry.all(20),
                  child: Column(
                    spacing: 15,
                    children: [
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Wrap(
                          direction: Axis.vertical,
                          children: [
                            CustomText(
                              "Hello!",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 36,
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: CustomText(
                                "Welcome back",
                                isHeader: true,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontSize: 36
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),


                      CustomText(
                        "Connect to your Jewellery store and manage services with your credentials.",
                        isSmall: true,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),

                      CustomTextField(hintText: 'User Name*',controller: controller.userNameController,),
                      CustomTextField(hintText: 'Password*',controller: controller.passwordController,),
                      Row(
                        children: [
                          Expanded(child: CustomButton(text: 'Login',
                          onPressed: () {
                            if ((controller.formKey.currentState?.validate() ?? false)) {
                              controller.onSignIn(context);
                            }
                          },)),
                        ],
                      ),
                      CustomText(
                        " © 2024 Cixcent Technologies Pvt Ltd.",
                        isSmall: true,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
