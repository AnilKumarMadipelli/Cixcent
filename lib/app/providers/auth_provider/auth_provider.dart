import 'package:cixcent_assignment/app/utills/debug_utils.dart';
import 'package:get/get.dart';

import '../../state_manager/provider_handler.dart';

class AuthProvider{
  static const endPoint = "/api/Account";
  static const endPointBarCode = "/api/Estimation/BarcodeDetails";

  /// Method to Login with username and password.
  static Future<Map<String, dynamic>> postLoginWithCredentialsAPICall({
    required String userName,
    required String password,
  }) async {
    var body = {
      "username": userName,
      "password": password,
    };
    return await Get.find<ProvidersHandler>().requestApi(
      RequestMethod.post,
      path: endPoint,
      body: body,
    );
  }

  static Future<Map<String, dynamic>> searchBarCodeNumber({
    required String clientReference,
    required String inventorySourceId,
    required String bardcodeNumber,
  }) async {
    var body = {
      "clientReference": clientReference,
      "inventorySourceId": inventorySourceId,
      "barcodeNumber": bardcodeNumber,
    };
    DebugUtils.printInfo(body.toString());
    return await Get.find<ProvidersHandler>().requestApi(
      RequestMethod.post,
      boolAuthToken: true,
      headers: {
        "clientReference": clientReference,
      },
      path: endPointBarCode,
      body: body,
    );
  }

}