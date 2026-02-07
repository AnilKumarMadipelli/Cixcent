import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../state_manager/provider_handler.dart';
import '../state_manager/storage_repository.dart';
import 'constants.dart';

/// Initialize classes that handle data/ business logic
class DependencyInjection {
  /// Initialize app wide Repositories, Services, Utilities here
  Future init() async {
    /// Repositories
    await GetStorage.init(Constants.Auth_Repo);
    Get.putAsync(() async => await ProvidersHandler(), permanent: true);
    Get.putAsync(() async => await StorageRepository(), permanent: true);
  }
}
