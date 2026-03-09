import 'package:surgtest/core/enums/request_method.dart';

class RequestSettings {
  String endPoint;
  bool authenticated;
  RequestMethod method;
  dynamic params;

  RequestSettings(this.endPoint, this.method, { this.params, this.authenticated = true });
}