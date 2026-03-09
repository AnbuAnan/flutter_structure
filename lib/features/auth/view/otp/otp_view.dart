import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:surgtest/app/common_widgets/button.dart';
import 'package:surgtest/app/common_widgets/tap_outside_unfocus.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';
import 'package:surgtest/features/auth/view/email/email_controller.dart';
import 'package:surgtest/features/auth/view/otp/otp_controller.dart';
import 'package:surgtest/locator.dart';

class OTPView extends ConsumerStatefulWidget {
  const OTPView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OTPViewState();
}

class _OTPViewState extends ConsumerState<OTPView> {
  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(otpControllerProvider.notifier);
    final state = ref.watch(otpControllerProvider);
    return TapOutsideUnfocus(
      child: Scaffold(
        body: PopScope(
          canPop: !state.isLoading,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 36),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Check your Email',
                      style: AppTextStyle.headlineSmall.copyWith(fontWeight: FontWeightSemiBold),
                    ),
                    gapH4,
                    GestureDetector(
                      onTap: () => navigationService.pop(),
                      child: RichText(
                          text: TextSpan(children: [
                        TextSpan(
                          text: 'We just sent a temporary identification code to\n${ref.read(emailControllerProvider.notifier).emailFormFieldController.text}.',
                          style: AppTextStyle.labelMedium.copyWith(fontWeight: FontWeightRegular),
                        ),
                        TextSpan(
                          text: ' Not you?',
                          style: AppTextStyle.labelMedium.copyWith(fontWeight: FontWeightRegular, color: AppColor.focusBorder),
                        )
                      ])),
                    ),
                    gapH20,
                    Center(
                      child: Pinput(
                        length: 6,
                        controller: controller.pinController,
                        closeKeyboardWhenCompleted: true,
                        defaultPinTheme: PinTheme(
                          height: 50,
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          width: 46,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            color: AppColor.background,
                            border: Border.all(color: AppColor.outline, width: 1),
                          ),
                        ),
                        focusedPinTheme: PinTheme(
                          height: 50,
                          width: 46,
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            color: AppColor.background,
                            border: Border.all(color: AppColor.focusBorder, width: 1),
                          ),
                        ),
                        errorPinTheme: PinTheme(
                          height: 50,
                          width: 46,
                          margin: EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            color: AppColor.background,
                            border: Border.all(color: AppColor.error, width: 1),
                          ),
                        ),
                        hapticFeedbackType: HapticFeedbackType.lightImpact,
                        keyboardType: TextInputType.number,
                        onCompleted: (value) => controller.nextStep(),
                        showCursor: false,
                        onChanged: (value) {
                          if (value.length == 6) {
                            controller.disableButton = false;
                          } else {
                            controller.disableButton = true;
                          }
                        },
                        validator: (value) {
                          if (value != null && value.isEmpty) {
                            return "Required";
                          } else if (value != null && value.length <= 5) {
                            return "Enter a valid OTP";
                          }
                          return null;
                        },
                      ),
                    ),
                    gapH20,
                    Center(
                        child: GestureDetector(
                      onTap: () {
                        controller.resetTimer();
                      },
                      child: Text(
                        '${controller.timerString.$1}',
                        style: controller.timerString.$2,
                      ),
                    )),
                    gapH20,
                    SizedBox(
                      width: double.infinity,
                      child: Button(
                        'Verify',
                        disabled: controller.disableButton,
                        isLoading: state.isLoading,
                        key: ValueKey('btnnext'),
                        onPressed: () => controller.nextStep(),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
