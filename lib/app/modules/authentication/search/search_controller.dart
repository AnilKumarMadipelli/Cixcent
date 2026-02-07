import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../models/auth_model/post_login.dart';
import '../../../providers/auth_provider/auth_provider.dart';
import '../../../state_manager/storage_repository.dart';
import '../../../utills/debug_utils.dart';

class ModuleSearchController extends GetxController{

  TextEditingController searchController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final loginResponse = LoginResponse().obs;

  @override
  void onInit() {
    super.onInit();
    // Load data immediately on init so it's ready before the frame renders
    loadStoredData();
  }

  void loadStoredData() {
    final storedData = StorageRepository.getLoginData();
    loginResponse.value = storedData; // .value triggers the UI update
  }

  void searchModule(BuildContext context) async{
    Map<String, dynamic> mapToReturn = {};
    try {
      mapToReturn = await AuthProvider.searchBarCodeNumber(
        bardcodeNumber: searchController.text,
        clientReference: loginResponse.value.user.clientReference.toString(),
        inventorySourceId: '1'
      );
    } catch (e) {
      DebugUtils.printError(e);
    } finally {
      DebugUtils.printInfo(mapToReturn.toString());
    }
  }

}