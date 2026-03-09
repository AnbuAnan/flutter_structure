import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:surgtest/features/auth/models/user.dart';

class PreferenceService {
  static const String bearerToken = "ACCESSTOKEN";
  static const String userName = "USERNAME";
  static const String deviceId = "DEVICEID";
  static const String emailId = "EMAILID";
  static const String userInfo = "USER";

  late SharedPreferences pref;

  init() async {
    pref = await SharedPreferences.getInstance();
  }

  setBearerToken(String value) {
    pref.setString(bearerToken, value);
    debugPrint("Bearer Token stored successfully");
  }

  String getBearerToken() {
    return pref.getString(bearerToken) ?? '';
  }

  setDeviceId(String value) {
    pref.setString(deviceId, value);
    debugPrint("DeviceId stored successfully");
  }

  String getDeviceId() {
    return pref.getString(deviceId) ?? "";
  }

  setUserInfo(User user) {
    pref.setString(userInfo, user.toString());
    debugPrint("DeviceId stored successfully");
  }

  User? getUserInfo() {
    String? _userInfo = pref.getString(userInfo);
    if (_userInfo == null || _userInfo.isEmpty) {
      return null;
    }
    return User.fromJson(jsonDecode(_userInfo ?? ''));
  }

  String getAllInfo() {
    return jsonEncode(pref.getKeys().where((element) => element != userName).map((e) => {e: pref.get(e)}).toList());
  }

  setemailID(String email) {
    pref.setString(emailId, email);
    debugPrint("EmailId stored successfully");
  }

  String getEmailId() {
    return pref.getString(emailId) ?? "";
  }
}
