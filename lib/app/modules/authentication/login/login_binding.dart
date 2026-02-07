import 'package:cixcent_assignment/app/modules/authentication/login/login_controller.dart';
import 'package:get/get.dart';

class LoginBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(()=>LoginController());
  }
}