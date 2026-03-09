import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:surgtest/api/masters_request.dart';
import 'package:surgtest/api/user_request.dart';
import 'package:surgtest/core/models/message.dart';
import 'package:surgtest/features/auth/models/register.dart';
import 'package:surgtest/features/auth/models/speciality.dart';
import 'package:surgtest/features/auth/models/designation.dart';
import 'package:surgtest/features/auth/models/email_validation_model.dart';
import 'package:surgtest/features/auth/models/user.dart';
import 'package:surgtest/features/auth/models/user_name.dart';
import 'package:surgtest/features/auth/view/specialty/select_specialty_view.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/router.dart';

import '../../../api/auth_request.dart';
import '../models/login.dart';

class DioAuthRepository {
  AuthRequest authRequest;
  MastersRequest mastersRequest;
  UserRequest userRequest;
  User? _info;

  DioAuthRepository({required this.authRequest, required this.mastersRequest, required this.userRequest});

  Oboardingnavgiation({bool forceRefresh = false}) async {
    _info = preferenceService.getUserInfo();

    if (forceRefresh == true) {
      _info = await userInfo();
    }

    

    if (_info?.designation == null) {
      navigationService.popAllAndPushNamed(Routes.register);
    } else if (_info?.category == null) {
      navigationService.popAllAndPushNamed(Routes.select_Speciality,arguments: SelectSpecialityViewNavigation.splash);
    } else if (preferenceService.getBearerToken().isNotEmpty) {
      navigationService.popAllAndPushNamed(Routes.dashboard);
    }
  }

  //*
  //
  //
  //
  Future<EmailValidation> emailValidation(String email) => apiBaseService.request<EmailValidation>(authRequest.emailValidation(email), (data) => EmailValidation.fromJson(data));

  Future<Login> login(String email, String password) => apiBaseService.request<Login>(authRequest.login(email, password), (data) => Login.fromJson(data));

  Future<UserName> sendOTP(String email) => apiBaseService.request<UserName>(authRequest.sentOtp(email), (data) => UserName.fromJson(data));

  Future<Message> verifyOTP(int otp, String email) => apiBaseService.request<Message>(authRequest.verifyOtp(otp, email), (data) => Message.fromJson(data));

  Future<Message> sendForgotPasswordLink(String email) => apiBaseService.request<Message>(authRequest.forgotPassword(email), (data) => Message.fromJson(data));

  Future<List<Speciality>> getCategory() => apiBaseService.requestList<Speciality>(mastersRequest.fetchSpecialityList(), (data) => (data as List<dynamic>).map((item) => Speciality.fromJson(item as Map<String, dynamic>)).toList());

  Future<User> userInfo() => apiBaseService.request<User>(userRequest.fetchUserInfo(), (data) => User.fromJson(data));

  Future<Speciality> updateSpeciality(int specialityId) => apiBaseService.request<Speciality>(userRequest.updateUserSpeciality(specialityId), (data) => Speciality.fromJson(data));

  Future<List<Designation>> getDesignation() =>
      apiBaseService.requestList<Designation>(mastersRequest.fetchDesignationList(), (data) => (data as List<dynamic>).map((item) => Designation.fromJson(item as Map<String, dynamic>)).toList());

  Future<Register> registerUser(String email, String firstName, String lastName, String countryCode, String phoneNumber, int designationId, int specialityId, String password) =>
      apiBaseService.request<Register>(authRequest.register(email, firstName, lastName, countryCode, phoneNumber, designationId, specialityId, password), (data) => Register.fromJson(data));
}

final authRepositoryProvider = Provider<DioAuthRepository>((ref) {
  return DioAuthRepository(authRequest: AuthRequest(), mastersRequest: MastersRequest(), userRequest: UserRequest());
});
