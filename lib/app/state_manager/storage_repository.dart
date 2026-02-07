import 'package:cixcent_assignment/app/models/auth_model/post_login.dart';
import 'package:get_storage/get_storage.dart';

import '../utills/constants.dart';

class StorageRepository{
  static final GetStorage _appStorage = GetStorage(Constants.Auth_Repo);

  /// App Route Setters
  static setAppRoute(String value) => _appStorage.write('appRoute', value);

  /// Setters
  setAccessToken(String value) => _appStorage.write('token', value);

  static String getAccessToken() => _appStorage.read('token') ?? "";

// storage_repository.dart

  static LoginResponse getLoginData() {
    // 1. Read the data (GetStorage returns a Map<String, dynamic>)
    final data = _appStorage.read('issueSource');

    // 2. If null, return a default empty response to avoid crashes
    if (data == null) {
      return LoginResponse();
    }

    // 3. Convert the Map back into your LoginResponse object
    return LoginResponse.fromJson(data);
  }

  static Future<void> setLoginDate(LoginResponse issueSource) async {
    // 4. CRITICAL: You must call .toJson() here!
    // This converts your LoginResponse object into a Map<String, dynamic>
    await _appStorage.write('issueSource', issueSource.toJson());
  }

}