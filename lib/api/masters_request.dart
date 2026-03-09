import 'package:surgtest/core/enums/request_method.dart';
import 'package:surgtest/core/models/request_setting.dart';

class MastersRequest {
  //*

  RequestSettings fetchSpecialityList() {
    return RequestSettings("/core/v1/category-list/", RequestMethod.GET, params: null, authenticated: false);
  }

  RequestSettings fetchDesignationList() {
    return RequestSettings("/core/v1/designation-list/", RequestMethod.GET, params: null, authenticated: false);
  }
}
