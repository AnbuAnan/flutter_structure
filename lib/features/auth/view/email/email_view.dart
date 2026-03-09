import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:surgtest/app/common_widgets/button.dart';
import 'package:surgtest/app/common_widgets/edit_text_field.dart';
import 'package:surgtest/app/common_widgets/tap_outside_unfocus.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/styles/text_styles.dart';
import 'package:surgtest/features/auth/view/email/email_controller.dart';

class EmailView extends ConsumerWidget {
  const EmailView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(emailControllerProvider.notifier);
    final state = ref.watch(emailControllerProvider);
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
                      'Welcome to Surgtest',
                      style: AppTextStyle.headlineSmall.copyWith(fontWeight: FontWeightSemiBold),
                    ),
                    gapH4,
                    Text(
                      'Let’s start with your email id to verify and continue with Surgtest',
                      style: AppTextStyle.labelMedium.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH16,
                    Text(
                      'Email Id',
                      style: AppTextStyle.labelSmall.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH8,
                    EditTextField(
                      '',
                      controller.emailFormFieldController,
                      placeholder: 'example@surgtest.com',
                      autoFocus: true,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (value) {},
                      onChanged: (value) {
                        if (value.length > 3) {
                          controller.disableButton = false;
                        } else {
                          controller.disableButton = true;
                        }
                        ref.invalidate(emailControllerProvider);
                      },
                    ),
                    gapH24,
                    SizedBox(
                      width: double.infinity,
                      child: Button(
                        'Continue',
                        disabled: controller.disableButton,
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
