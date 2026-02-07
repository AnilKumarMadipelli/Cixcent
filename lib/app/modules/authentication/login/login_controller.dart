import 'package:cixcent_assignment/app/models/auth_model/post_login.dart';
import 'package:cixcent_assignment/app/providers/auth_provider/auth_provider.dart';
import 'package:cixcent_assignment/app/state_manager/storage_repository.dart';
import 'package:cixcent_assignment/app/utills/app_routes.dart';
import 'package:cixcent_assignment/app/utills/debug_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  LoginResponse _loginResponse = LoginResponse();

  TextEditingController userNameController = TextEditingController(
    text: "viveka1",
  );
  TextEditingController passwordController = TextEditingController(
    text: "password@123",
  );

  @override
  void onReady() {
    userNameController.text = "viveka1";
    passwordController.text = "password@123";
    super.onReady();
  }

  Future onSignIn(BuildContext context) async {
    Map<String, dynamic> mapToReturn = {};
    try {
      mapToReturn = await AuthProvider.postLoginWithCredentialsAPICall(
        userName: userNameController.text,
        password: passwordController.text.trim(),
      );
    } catch (e) {
      DebugUtils.printError(e);
    } finally {
      DebugUtils.printInfo(mapToReturn.toString());
      _loginResponse = LoginResponse.fromJson(mapToReturn);
    }
    if (_loginResponse.success == true) {
      Get.snackbar(
        "Success",
        "${_loginResponse.user.firstName} Login success",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.grey
      );
      StorageRepository().setAccessToken(_loginResponse.user.token.toString());
StorageRepository.setLoginDate(_loginResponse);
Get.offAllNamed(AppRoutes.home);
    } else {
      Get.snackbar(
        "Failed",
        _loginResponse.message,
        snackPosition: SnackPosition.BOTTOM,
      );    }
  }
}
