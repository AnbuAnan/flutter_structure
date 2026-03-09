import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:surgtest/core/enums/request_method.dart';
import 'package:surgtest/core/errors/error_model.dart';
import 'package:surgtest/core/errors/error_response_exception.dart';
import 'package:surgtest/core/errors/no_reponse_exception.dart';
import 'package:surgtest/core/models/request_setting.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/services/event_bus_service.dart';
import 'package:surgtest/utils/api_base_helper.dart';
import '../utils/logger.dart';

class ApiBaseService extends ApiBaseHelper {
  final Dio _dio = Dio()..interceptors.add(PrettyDioLogger(error: true, request: true, requestBody: true, responseBody: true, requestHeader: true));

  Future<List<T>> requestList<T>(RequestSettings settings, List<T> Function(dynamic data) builder) async {
    try {
      var response = await _sendAsync(getMethod(settings.method), settings.endPoint, settings.params, authenticated: settings.authenticated);
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 202) {
          return builder(response.data);
        }
      }
    } on TimeoutException {
      _showDialog('Server Error', "There is a problem connecting server");
    } on ErrorResponseException catch (exception) {
      throw ErrorResponseException(error: exception.error);
    } catch (exception, stacktrace) {
      Logger.e(exception.toString(), e: exception, s: stacktrace);
    }
    throw NoResponseException(
      message: "No Response: something went wrong",
    );
  }

  Future<T> request<T>(RequestSettings settings, T Function(dynamic data) builder) async {
    try {
      var response = await _sendAsync(getMethod(settings.method), settings.endPoint, settings.params, authenticated: settings.authenticated);
      if (response != null) {
        if (response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 202) {
          return builder(response.data);
        }
      }
    } on TimeoutException {
      _showDialog('Server Error', "There is a problem connecting server");
    } on ErrorResponseException catch (exception) {
      throw ErrorResponseException(error: exception.error);
    } catch (exception, stacktrace) {
      Logger.e(exception.toString(), e: exception, s: stacktrace);
    }
    throw NoResponseException(
      message: "No Response: something went wrong",
    );
  }

  Future<Response?> _sendAsync(String method, String endPoint, Object? body, {Map<String, String>? queryParams, bool authenticated = true}) async {
    String baseUrl = appConfigService.config.baseApiUrl!;

    Logger.d(baseUrl);

    Logger.d(endPoint);

    endPoint = endPoint.startsWith("http") ? endPoint : baseUrl + endPoint;
    var url = Uri.parse(endPoint + (queryParams != null ? Uri(queryParameters: queryParams).query : ""));
    Logger.d(url.toString());
    analyticsService.timerEvent(url.path);

    if (!endPoint.endsWith('/')) {
      endPoint + "/";
    }

    // Create Dio Request Options
    RequestOptions options = RequestOptions(
      baseUrl: baseUrl,
      queryParameters: queryParams != null ? queryParams : {},
      method: method,
      headers: await _headers(body, authenticated),
      data: jsonEncode(body),
      connectTimeout: Duration(seconds: 15),
      persistentConnection: true,
      receiveTimeout: Duration(seconds: 15),
      path: endPoint,
    );

    // Add Body Content to Request
    if (body is FormData) {
      options.contentType = Headers.formUrlEncodedContentType;
    } else if (body != null) {
      options.data = jsonEncode(body);
      options.contentType = Headers.jsonContentType;
    }

    // Declared Dio Response Object
    Response? response;

    // Send Request using Dio
    try {
      response = await _dio.fetch(options);
      analyticsService.logNetwork(url.path, method, body, response.data);
      return _handleResponse(response);
    } on DioException catch (exception, stacktrace) {
      Logger.d("ERROR EXCEPTION $exception", e: exception, s: stacktrace);
      _handleDioError(exception);
    } on PlatformException catch (error) {
      Logger.e("Platform Exception: ${error.message}", e: error, s: StackTrace.current);
      //TODO
      // return _handlePlatformError(error); // Return appropriate error response
    } catch (error) {
      Logger.e("Dio Error: ${error.toString()}", s: StackTrace.current);
      throw Exception("Network Error"); // More specific error message
    }
    return null;
  }

  // Add Headers according to [body] Object Type
  // Add Authentication Token if [authenticated] is true
  Future<Map<String, String>> _headers(Object? body, bool authenticated) async {
    Map<String, String> headerParams = {};
    headerParams[Headers.contentTypeHeader] = "application/json";

    if (body is String) {
      headerParams[HttpHeaders.contentTypeHeader] = "application/x-www-form-urlencoded";
    } else if (body is Map || body is List) {
      headerParams[Headers.acceptHeader] = "application/json";
      headerParams[Headers.contentTypeHeader] = "application/json";
    } else if (body is FormData) {
      headerParams[Headers.acceptHeader] = "application/json";
    }

    if (authenticated) {
      headerParams[HttpHeaders.authorizationHeader] = "token " + preferenceService.getBearerToken();
    }

    try {
      Map<String, String>? deviceHeader = await deviceService.getDeviceInfoHeaders();
      if (deviceHeader != null) {
        headerParams.addAll(deviceHeader);
      }
      headerParams['app-version'] = deviceService.version!;
    } catch (ex, s) {
      Logger.e("App Version Error: ${ex.toString()}", s: s);
    }
    return headerParams;
  }

  // Handle Dio Errors
  Future<Response?> _handleResponse(Response? response) async {
    if (response == null) {
      return null;
    }
    int statusCode = response.statusCode ?? 500;
    if (statusCode >= 200 && statusCode < 300) {
      eventBusService.eventBus.fire(GlobalMessageHandler("Success", show: false));
      return response;
    } else if (statusCode == 401) {
      _handleUnauthorizedResponse(response);
      return null;
    } else if (statusCode >= 400 && statusCode < 500) {
      var error = await _handleApiError(response, true);
      throw ErrorResponseException(error: error);
    } else if (statusCode >= 500) {
      _handleServerError(response);
      return null;
    } else {
      throw Exception("API Error: $statusCode - ${response.data}");
    }
  }

  void _showDialog(String title, String description) {
    dialogService.showDialog(title: title, description: description);
  }

  void _handleUnauthorizedResponse(Response response) {
    Fluttertoast.showToast(msg: "Your session has expired. Please login again");
    Logger.e("Response Status Code: 401", s: StackTrace.current);
    analyticsService.logEvent("Logout", {});
    preferenceService.pref.clear();
    // TODO: locator<AuthRepo>().logout();
  }

  void _handleServerError(Response response) {
    if (!kReleaseMode) {
      eventBusService.eventBus.fire(GlobalMessageHandler("Internal Server Error", show: true));
    }
    Logger.e("response printing from handle response $response 500", s: StackTrace.current);
  }

  Future<ErrorResponse?> _handleApiError(Response response, bool showDialog) async {
    print("gopi${response}");
    ErrorResponse? error = await handleApiError(response, false);
    print(error);
    if (showDialog && error != null) {
      _showDialog(error.title ?? 'Error', error.getSingleMessage());
    }
    return error;
  }

  Future<Response?> _handleDioError(DioException dioErro) async {
    switch (dioErro.type) {
      case DioExceptionType.cancel:
        Logger.e("Request to API server was cancelled", s: dioErro.stackTrace);
        break;
      case DioExceptionType.connectionTimeout:
        Logger.e("Connection timeout with API server", s: dioErro.stackTrace);
        break;
      case DioExceptionType.connectionError:
        Logger.e("Connection to API server failed due to internet connection", s: dioErro.stackTrace);
        break;
      case DioExceptionType.receiveTimeout:
        Logger.e("Receive timeout in connection with API server", s: dioErro.stackTrace);
        break;
      case DioExceptionType.badResponse:
        var error = await _handleApiError(dioErro.response!, true);
        throw ErrorResponseException(error: error);
      case DioExceptionType.sendTimeout:
        Logger.e("Send timeout in connection with API server", s: dioErro.stackTrace);
        break;
      default:
        throw Exception("Something went wrong: ${dioErro.message}");
    }
    return null;
  }
}

String getMethod(RequestMethod requestMethod) {
  switch (requestMethod) {
    case RequestMethod.POST:
      return "POST";
    case RequestMethod.GET:
      return "GET";
    case RequestMethod.PATCH:
      return "PATCH";
    case RequestMethod.PUT:
      return "PUT";
    case RequestMethod.DELETE:
      return "DELETE";
    default:
      return "";
  }
}
