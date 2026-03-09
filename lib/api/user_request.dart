import 'package:surgtest/core/enums/request_method.dart';
import 'package:surgtest/core/models/request_setting.dart';

class UserRequest {
  //*

  RequestSettings logout() {
    return RequestSettings("/users/v1/logout/", RequestMethod.DELETE, params: null, authenticated: true);
  }

  RequestSettings fetchUserInfo() {
    return RequestSettings("/users/v1/user-info/", RequestMethod.GET, params: null, authenticated: true);
  }

  RequestSettings updateUserSpeciality(int specialityId) {
    Map params = {};
    params["category"] = specialityId;
    return RequestSettings("/users/v1/user-category/", RequestMethod.PUT, params: params, authenticated: true);
  }

  RequestSettings updateUserInfo(int id, String username, String personName, String countryCode, String phoneNumber, int designationId, int categoryId) {
    Map params = {};
    params["id"] = id;
    params["username"] = username;
    params["person_name"] = personName;
    params["phone"] = phoneNumber;
    params["country_code"] = countryCode;
    params["category"] = designationId;
    params["designation"] = designationId;
    return RequestSettings("/users/v1/user-info/", RequestMethod.PUT, params: params, authenticated: true);
  }
}
