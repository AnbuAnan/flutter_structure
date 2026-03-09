import '../core/models/request_setting.dart';
import '../core/enums/request_method.dart';

class AuthRequest {
  //*

  RequestSettings emailValidation(String email) {
    Map params = {};
    params["email"] = email;
    return RequestSettings("/users/v1/email-validation/", RequestMethod.POST, params: params, authenticated: false);
  }

  RequestSettings login(String email, String password) {
    Map params = {};
    params["email"] = email;
    params["password"] = password;
    return RequestSettings("/users/v1/login/", RequestMethod.POST, params: params, authenticated: false);
  }

  RequestSettings sentOtp(String username) {
    Map params = {};
    params["username"] = username;
    return RequestSettings("/users/v1/send-otp/", RequestMethod.POST, params: params, authenticated: false);
  }

  RequestSettings verifyOtp(int otp, String username) {
    Map params = {};
    params["username"] = username;
    params["otp"] = otp;
    return RequestSettings("/users/v1/verify-otp/", RequestMethod.PUT, params: params, authenticated: false);
  }

  RequestSettings register(String username, String first_name, String last_name, String countryCode, String phoneNumber, int designationId,int specialityId,String password) {
    Map params = {};
    params["username"] = username;
    params["first_name"] = first_name;
    last_name.isEmpty ? null : params["last_name"] = last_name;
    params["country"] = countryCode;
    params["phone"] = phoneNumber;
    params["designation"] = designationId;
     params["category"] = specialityId;
    params["password"] = password;
    print(params);
    return RequestSettings("/users/v1/register/", RequestMethod.POST, params: params, authenticated: false);
  }

  RequestSettings forgotPassword(String email) {
    Map params = {};
    params["email"] = email;
    return RequestSettings("/users/v1/forget-password/send-link/", RequestMethod.POST, params: params, authenticated: false);
  }

  RequestSettings verifyForgotPassword(String password, String uuid) {
    Map params = {};
    params["password"] = password;
    params["confirm_password"] = password;
    return RequestSettings("/users/v1/forget-password/verify-link/{$uuid}/", RequestMethod.POST, params: params, authenticated: false);
  }

}
