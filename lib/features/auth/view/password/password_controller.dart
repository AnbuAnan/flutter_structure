import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:surgtest/core/models/message.dart';
import 'package:surgtest/features/auth/models/login.dart';
import 'package:surgtest/features/auth/view/email/email_controller.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/services/dialog_service/alert_response.dart';
import 'package:vgts_plugin/form/utils/form_field_controller.dart';

import '../../data/auth_repository.dart';

part 'password_controller.g.dart';

@riverpod
class PasswordViewController extends _$PasswordViewController {
  String? email;
  bool? buttonLoading;

  @override
  AsyncValue<void> build() {
    email = ref.read(emailControllerProvider.notifier).emailFormFieldController.text;
    return AsyncValue.data(null);
  }

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  PasswordFormFieldController passwordFormFieldController = PasswordFormFieldController(ValueKey('txtpasspord'), required: true);

  nextStep() async {
    if (passwordFormFieldController.text.length < 4) {
      return showToast("Please Enter a valid Password", context: navigationService.navigatorKey.currentContext);
    }

    try {
      state = const AsyncValue.loading();
      Login response = await ref.read(authRepositoryProvider).login(email ?? '', passwordFormFieldController.text);
      state = AsyncValue.data(null);

      if (response.token != null) {
        await preferenceService.setBearerToken(response.token!);
        ref.read(authRepositoryProvider).Oboardingnavgiation(forceRefresh: true);
      }
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
  }

  sendEmail() async {
    try {
      state = AsyncValue.loading();
      Message message = await ref.read(authRepositoryProvider).sendForgotPasswordLink(email ?? "");

      if (message.message != null) {
        showToast(message.message, context: navigationService.navigatorKey.currentContext);
      }
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
    state = AsyncValue.data(null);
    dialogService.dialogComplete(AlertResponse(status: true));
  }
}
