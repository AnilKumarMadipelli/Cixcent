import 'dart:convert';
import 'dart:isolate';

import 'package:cixcent_assignment/app/state_manager/storage_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../utills/constants.dart';
import '../utills/debug_utils.dart';

bool isTokenExpire = false;

enum RequestMethod {
  get,
  post,
  patch,
  put,
  delete,
}

///  Provider used to interact with backend API
class ProvidersHandler extends GetConnect {
  // ProvidersHandler() {
  //   super.timeout = 10.seconds;
  // }

  static const API_REQUEST_ERROR = 'API_REQUEST_ERROR';
  static const STATUS_CODE = 'API_STATUS_CODE';
  static const STATUS = 'status';
  static const MESSAGE = 'message';

  Future<Map<String, dynamic>> requestApi(
      RequestMethod method, {
        final Map<String, dynamic>? params,
        final String path = '',
        final Map<String, dynamic>? body,
        final Map<String, String>? headers,
        final boolAuthToken = false,
        final boolOverrideAuth = false,
      }) async {
    super.timeout = Duration(seconds: (path == "/farmer/basicInfo" ? 180 : 30));
    return await _getAPIResponse(
      method,
      Constants.DEV_API_BASE + Constants.CURRENT_VERSION + path,
      headers ?? {},
      params: params,
      body: body,
      boolAuthToken: boolAuthToken,
    ).timeout(Duration(seconds: path == "/farmer/basicInfo" ? 180 : 30));
  }

  Future<Map<String, dynamic>> _getAPIResponse(
      RequestMethod method,
      final String url,
      Map<String, String> headers, {
        final Map<String, dynamic>? params,
        final Map<String, dynamic>? body,
        final bool? boolAuthToken,
      }) async {
    Response response;
    const ApplicationJson = Constants.APPLICATION_JSON;
    Map<String, dynamic> respBody = {};

    headers = boolAuthToken != null && boolAuthToken == true
        ? {
      Constants.ACCEPT: Constants.ACCEPT_ALL,
      Constants.AUTHORIZATION:
      '${Constants.BEARER} ${StorageRepository.getAccessToken()}'
    }
        : headers.isNotEmpty
        ? headers
        : {};

    // DebugUtils.printCT("API Headers $headers");

    switch (method) {
      case RequestMethod.get:
        response = await get(
          url,
          query: params,
          contentType: ApplicationJson,
          headers: headers,
        );
        break;

      case RequestMethod.delete:
        response = await delete(url,
            query: params, contentType: ApplicationJson, headers: headers);
        break;

      case RequestMethod.post:
        response = await post(url, body ?? {},
            query: params, contentType: ApplicationJson, headers: headers);
        break;

      case RequestMethod.put:
        response = await put(url, body ?? {},
            query: params ?? {},
            contentType: ApplicationJson,
            headers: headers);
        break;

      case RequestMethod.patch:
        response = await patch(url, body ?? {},
            query: params, contentType: ApplicationJson, headers: headers);
        break;

      default:
        throw Exception('Request Method: $method not implemented');
    }
    try {
      // Conditionally parse the response based on platform
      if (kIsWeb) {
        // Web platform - use direct parsing
        respBody = await jsonDecode(jsonEncode(response.body ?? {}));
      } else {
        // Mobile/desktop - use `compute` for isolates
        respBody = await _parseJson(response.body ?? {});
      }
      DebugUtils.printCT("json encoded ResponseBody ${jsonEncode(respBody)}");
      DebugUtils.printCT("url $url");
    } catch (e) {
      DebugUtils.printError('on this $e');
    }
    final statusCode = response.statusCode;
    DebugUtils.printCT("statusCode $statusCode");
    if (statusCode == null || statusCode < 200 || statusCode >= 300) {
      if (statusCode == null) {
        await 5.seconds.delay();
      } else if (statusCode == 400) {
        await 2.seconds.delay();
      } else if (statusCode == 403) {
        if (isTokenExpire == false) {

          isTokenExpire = true;
        }
      } else {}
    }
    DebugUtils.printCT("URL: $url Provider ResponseBody: $respBody");

    return respBody;
  }

  Future<Map<String, dynamic>> _parseJson(
      Map<String, dynamic> responseBody) async {
    if (kIsWeb) {
      return responseBody;
    } else {
      final response = await Isolate.run(() {
        return jsonEncode(responseBody);
      });
      return jsonDecode(response);
    }
  }
}
