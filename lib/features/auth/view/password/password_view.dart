import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:surgtest/app/common_widgets/button.dart';
import 'package:surgtest/app/common_widgets/edit_text_field.dart';
import 'package:surgtest/app/common_widgets/tap_outside_unfocus.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';
import 'package:surgtest/features/auth/view/password/password_controller.dart';
import 'package:surgtest/locator.dart';

class PasswordView extends ConsumerStatefulWidget {
  const PasswordView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PasswordViewState();
}

class _PasswordViewState extends ConsumerState<PasswordView> {
  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(passwordViewControllerProvider.notifier);
    final state = ref.watch(passwordViewControllerProvider);
    return TapOutsideUnfocus(
      child: Scaffold(
        body: PopScope(
          canPop: !state.isLoading,
          child: SafeArea(
            child: Form(
              key: controller.formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back',
                      style: AppTextStyle.headlineSmall.copyWith(fontWeight: FontWeightSemiBold),
                    ),
                    gapH4,
                    GestureDetector(
                      onTap: () {
                        navigationService.pop();
                      },
                      child: RichText(
                          text: TextSpan(children: [
                        TextSpan(
                          text: 'Looks like we already know you\n${controller.email}',
                          style: AppTextStyle.labelMedium.copyWith(fontWeight: FontWeightRegular),
                        ),
                        TextSpan(
                          text: ' Not you?',
                          style: AppTextStyle.labelMedium.copyWith(fontWeight: FontWeightRegular, color: AppColor.focusBorder),
                        )
                      ])),
                    ),
                    gapH16,
                    Text(
                      'Password',
                      style: AppTextStyle.labelSmall.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH8,
                    EditTextField.password(
                      '',
                      controller.passwordFormFieldController,
                      placeholder: '',
                      autoFocus: false,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (value) => controller.nextStep(),
                    ),
                    gapH8,
                    GestureDetector(
                      onTap: () => dialogService.showBottomSheet(showCloseIcon: false, dismissable: !state.isLoading, child: ForgotPasswordBottomSheet()),
                      child: Text(
                        'Forgot Password?',
                        style: AppTextStyle.button.copyWith(
                          fontWeight: FontWeightRegular,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    gapH24,
                    SizedBox(
                      width: double.infinity,
                      child: Button(
                        'Login',
                        isLoading: state.isLoading,
                        key: ValueKey('btncontinue'),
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

class ForgotPasswordBottomSheet extends ConsumerWidget {
  const ForgotPasswordBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(passwordViewControllerProvider.notifier);
    final state = ref.watch(passwordViewControllerProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH25,
          Text('Forgot your password?', style: AppTextStyle.titleLarge.copyWith(fontWeight: FontWeightMedium, color: AppColor.TitleText)),
          gapHcustom(11),
          RichText(
              text: TextSpan(children: [
            TextSpan(
              text: 'Password reset link will be sent to',
              style: AppTextStyle.bodyMedium.copyWith(fontWeight: FontWeightMedium, color: AppColor.caption),
            ),
            TextSpan(
              text: '\n${controller.email}',
              style: AppTextStyle.bodyMedium.copyWith(fontWeight: FontWeightMedium, color: AppColor.textOnTertiary),
            ),
            TextSpan(
              text: ', Please check your inbox\nand spam folder',
              style: AppTextStyle.bodyMedium.copyWith(fontWeight: FontWeightMedium, color: AppColor.caption),
            ),
          ])),
          gapH25,
          Button(
            'Send email',
            key: ValueKey('btnemail'),
            onPressed: () => controller.sendEmail(),
            isLoading: state.isLoading,
            fullSize: true,
          ),
          gapH10,
        ],
      ),
    );
  }
}
