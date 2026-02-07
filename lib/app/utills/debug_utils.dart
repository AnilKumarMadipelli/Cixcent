import 'package:flutter/foundation.dart';

import 'constants.dart';

class DebugUtils {
  static void printCT(String string) {
    if (kDebugMode) {
      print(
          '\u001b[1m\u001b[33m${Constants.APP_NAME} : \u001b[34m $string \u001b[0m');
    }
  }

  static void printError(dynamic error) {
    if (kDebugMode) {
      // Error - Red
      print(
          '\u001b[1m\u001b[33m${Constants.APP_NAME} : \x1B[31;1m$error\x1B[0m');
    }
  }

  static void printInfo(String message) {
    if (kDebugMode) {
      // Info - Bright Yellow
      print(
          '\u001b[1m\u001b[33m${Constants.APP_NAME} : \x1B[93m====>$message\x1B[0m');
    }
  }

  static void printWarning(String message) {
    if (kDebugMode) {
      // Warning - Orange (using Bright Magenta as approximation)
      print(
          '\u001b[1m\u001b[33m${Constants.APP_NAME} : \x1B[38;5;208m$message\x1B[0m');
    }
  }
}
