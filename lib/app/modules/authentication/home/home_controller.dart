import 'package:cixcent_assignment/app/models/auth_model/post_login.dart';
import 'package:cixcent_assignment/app/state_manager/storage_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController{
  // In your Controller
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

}