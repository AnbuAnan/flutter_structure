import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/core/models/message.dart';
import 'package:surgtest/features/auth/data/auth_repository.dart';
import 'package:surgtest/features/auth/view/email/email_controller.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/router.dart';
import '../../../../app/styles/text_styles.dart';

part 'otp_controller.g.dart';

@riverpod
class OtpController extends _$OtpController {
  bool disableButton = true;
  int _seconds = 60;
  Timer? _timer;

  @override
  AsyncValue<void> build() {
    sendOTP();
    return AsyncValue.data(null);
  }

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController pinController = TextEditingController();

  void startTimer() {
    ref.onDispose(() {
      _timer?.cancel();
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_seconds > 0) {
        _seconds--;
      }
      if (_seconds == 0) {
        _timer?.cancel();
        state = AsyncValue.data(true); // Data true might represent that the timer has expired
      } else {
        state = AsyncValue.data(false);
      }
    });
  }

  void resetTimer() {
    pinController.clear();
    _timer?.cancel();
    _seconds = 60;
    startTimer(); // Restart timer automatically when reset
    state = AsyncValue.data(true);
  }

  (String, TextStyle) get timerString {
    if (_seconds == 0) {
      return ("Didn’t Receive Code? Resend Email", AppTextStyle.button.copyWith(fontWeight: FontWeightRegular, decoration: TextDecoration.underline, color: AppColor.textOnBackground));
    }
    final minutes = (_seconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_seconds % 60).toString().padLeft(2, '0');
    return ('Resend Code in $minutes:$seconds', AppTextStyle.button.copyWith(fontWeight: FontWeightRegular, color: AppColor.textCaption));
  }

  sendOTP() async {
    state = const AsyncValue.loading();
    String email = ref.read(emailControllerProvider.notifier).emailFormFieldController.text;
    await ref.read(authRepositoryProvider).sendOTP(email);
    state = AsyncValue.data(null);
    showToast('OTP Sent Successfully.', context: navigationService.navigatorKey.currentContext);
    startTimer();
  }

  nextStep() async {
    if (formKey.currentState?.validate() == false) {
      return;
    }

    try {
      state = const AsyncValue.loading();
      String email = ref.read(emailControllerProvider.notifier).emailFormFieldController.text;
      Message response = await ref.read(authRepositoryProvider).verifyOTP(int.parse(pinController.text), email);
      state = AsyncValue.data(null);

      if (response.message != null) {
        navigationService.popAllAndPushNamed(Routes.register);
      }
    } catch (e, s) {
      pinController.clear();
      state = AsyncValue.error(e, s);
    }
  }
}
