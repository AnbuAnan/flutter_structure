import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:surgtest/features/auth/data/auth_repository.dart';
import 'package:surgtest/features/auth/models/email_validation_model.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/router.dart';
import 'package:vgts_plugin/form/utils/form_field_controller.dart';

part 'email_controller.g.dart';

@riverpod
class EmailController extends _$EmailController {
  @override
  AsyncValue<void> build() {
    return AsyncValue.data(false);
  }

  EmailValidation? response;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  EmailFormFieldController emailFormFieldController = EmailFormFieldController(ValueKey('txtemail'), required: true);

  bool disableButton = true;

  nextStep() async {
    if (formKey.currentState?.validate() == false) {
      return;
    }

    try {
      state = const AsyncValue.loading();
      response = await ref.read(authRepositoryProvider).emailValidation(emailFormFieldController.text);
      state = AsyncValue.data(null);
      preferenceService.setemailID(emailFormFieldController.text);
      if (response?.newUser == true) {
        navigationService.pushNamed(Routes.otp);
      } else {
        navigationService.pushNamed(Routes.password);
      }
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
  }
}
