import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_launcher_icons/xml_templates.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:surgtest/app/common_widgets/button.dart';
import 'package:surgtest/app/common_widgets/edit_text_field.dart';
import 'package:surgtest/app/common_widgets/tap_outside_unfocus.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';
import 'package:surgtest/features/auth/view/register/register_controller.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/services/dialog_service/alert_response.dart';

class RegisterView extends ConsumerStatefulWidget {
  const RegisterView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _RegisterViewState();
}

class _RegisterViewState extends ConsumerState<RegisterView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = ref.read(registerControllerProvider.notifier);
      controller.fetchDesignation();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(registerControllerProvider.notifier);
    final state = ref.watch(registerControllerProvider);
    return TapOutsideUnfocus(
      child: Scaffold(
        body: PopScope(
          canPop: !state.isLoading,
          child: SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: controller.formKey,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 36),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(
                      'Register yourself',
                      style: AppTextStyle.headlineSmall.copyWith(fontWeight: FontWeightSemiBold),
                    ),
                    gapH4,
                    Text(
                      'Let’s create your Surgtest account',
                      style: AppTextStyle.labelMedium.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH16,
                    Text(
                      'First Name',
                      style: AppTextStyle.labelSmall.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH8,
                    EditTextField(
                      '',
                      controller.firstNameFormFieldController,
                      placeholder: '',
                      autoFocus: true,
                      textInputAction: TextInputAction.next,
                    ),
                    gapH16,
                    Text(
                      'Last Name',
                      style: AppTextStyle.labelSmall.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH8,
                    EditTextField(
                      '',
                      controller.lastNameFormFieldController,
                      placeholder: 'Optional',
                      autoFocus: true,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (value) {},
                    ),
                    gapH16,
                    Text(
                      'Mobile Number',
                      style: AppTextStyle.labelSmall.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH8,
                    EditTextField(
                      '',
                      controller.phoneNumberController,
                      placeholder: '1234567890',
                      autoFocus: true,
                      prefixIcon: InkWell(
                        onTap: () {},
                        child: Wrap(
                          children: [gapW10, Text('+91'), gapW5, Icon(MdiIcons.chevronDown, color: AppColor.icon, size: 19), gapW5],
                        ),
                      ),
                      textInputAction: TextInputAction.done,
                      onSubmitted: (value) {},
                    ),
                    gapH16,
                    Text(
                      'Designation',
                      style: AppTextStyle.labelSmall.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH8,
                    GestureDetector(
                      onTap: () => showDesignationBottomSheet(controller),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.focusBorder),
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          color: AppColor.background,
                        ),
                        child: Row(children: [
                          Text( controller.selectedDesignation == null ? "Select from options" :  controller.selectedDesignation?.name ?? ''),
                          Spacer(),
                          Icon(MdiIcons.chevronDown, color: AppColor.icon, size: 18),
                        ]),
                      ),
                    ),
                    gapH16,
                    Text(
                      'New Password',
                      style: AppTextStyle.labelSmall.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH8,
                    EditTextField.password(
                      '',
                      controller.newPasswordFormFieldController,
                      placeholder: '',
                      autoFocus: true,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (value) {
                        controller.ConfirmFormFieldController.focusNode.requestFocus();
                      },
                    ),
                    gapH16,
                    Text(
                      'Confirm Password',
                      style: AppTextStyle.labelSmall.copyWith(fontWeight: FontWeightRegular),
                    ),
                    gapH8,
                    EditTextField(
                      '',
                      controller.ConfirmFormFieldController,
                      placeholder: '',
                      autoFocus: true,
                      textInputAction: TextInputAction.done,
                      onChanged: (value) {
                        if (value != controller.newPasswordFormFieldController.text) {
                          controller.ConfirmFormFieldController.overrideErrorText = "Passowrd Does Not Match";
                        } else {
                          controller.ConfirmFormFieldController.overrideErrorText = null;
                        }
                      },
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 20,
              children: [
                Button(
                  'Create Account',
                  isLoading: state.isLoading,
                  
                  key: ValueKey('btncreate'),
                  onPressed: () => controller.nextStep(),
                ),
                gapH12,
                Text.rich(
                  textAlign: TextAlign.center,
                  //  style: AppTextStyle.labelSmall,
                  TextSpan(
                    text: 'By creating an account, I accept the ',
                    style: AppTextStyle.labelSmall.copyWith(color: AppColor.TextLight, fontWeight: FontWeightMedium),
                    children: <TextSpan>[
                      // TODO
                      // redirect to terms and condintions page
                      TextSpan(text: 'Terms & Conditions', style: AppTextStyle.labelSmall.copyWith(color: AppColor.textOnBackground, fontWeight: FontWeightMedium)),
                      TextSpan(text: ' & ', style: AppTextStyle.labelSmall.copyWith(color: AppColor.TextLight, fontWeight: FontWeightMedium)),
                      TextSpan(text: 'Privacy Policy', style: AppTextStyle.labelSmall.copyWith(color: AppColor.textOnBackground, fontWeight: FontWeightMedium)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<AlertResponse>? showDesignationBottomSheet(RegisterController controller) {
    return dialogService.showBottomSheet(
      showActionBar: true,
      showCloseIcon: false,
      dismissable: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH15,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Designations',
              style: AppTextStyle.titleLarge.copyWith(color: AppColor.TitleText, fontWeight: FontWeightSemiBold),
            ),
          ),
          gapH16,
          Divider(thickness: 0.15, color: AppColor.enabledText),
          gapH16,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(
                controller.designations.length,
                (index) => InkWell(
                  onTap: () {
                    dialogService.dialogComplete(AlertResponse(status: true));
                    controller.selectDesgination(controller.designations[index]);
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            controller.designations[index].name ?? '',
                            style: AppTextStyle.bodyLarge.copyWith(color: AppColor.TitleText),
                          ),
                          Spacer(),
                          Container(
                            width: 20.w,
                            height: 20.h,
                            decoration: BoxDecoration(
                              border: Border.all(color: controller.designations[index].isSelected == true ? AppColor.primary : AppColor.TitleText, width: controller.designations[index].isSelected == true ? 7 : 1),
                              shape: BoxShape.circle,
                            ),
                          )
                        ],
                      ),
                      gapH16,
                      Divider(thickness: 0.1, color: AppColor.enabledText, height: 0),
                      gapH16,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
