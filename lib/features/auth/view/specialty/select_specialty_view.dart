import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:surgtest/app/common_widgets/button.dart';
import 'package:surgtest/app/common_widgets/tap_outside_unfocus.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';
import 'package:surgtest/features/auth/models/speciality.dart';

import 'package:surgtest/features/auth/view/specialty/select_specialty_controller.dart';

enum SelectSpecialityViewNavigation { splash, register, dashbaord }

class SelectSpecialityView extends ConsumerStatefulWidget {
  final SelectSpecialityViewNavigation navigation;

  const SelectSpecialityView({required this.navigation, super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SelectSpecialityViewState();
}

class _SelectSpecialityViewState extends ConsumerState<SelectSpecialityView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = ref.read(selectSpecialityControllerProvider.notifier);
      controller.fetchCategory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(selectSpecialityControllerProvider.notifier);
    final state = ref.watch(selectSpecialityControllerProvider);

    return TapOutsideUnfocus(
      child: Scaffold(
        body: PopScope(
          canPop: (widget.navigation == SelectSpecialityViewNavigation.splash || widget.navigation == SelectSpecialityViewNavigation.dashbaord) ? false : !state.isLoading,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      'Select your speciality',
                      style: AppTextStyle.headlineSmall.copyWith(fontWeight: FontWeight.bold), // Adjusted FontWeight
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 4), // Assuming gapH4 is a similar SizedBox, replaced with inline code
                  Center(
                    child: Text(
                      'Choose what exam you are preparing for',
                      style: AppTextStyle.labelMedium.copyWith(fontWeight: FontWeight.normal), // Adjusted FontWeight
                      textAlign: TextAlign.center,
                    ),
                  ),
                  gapH35,
                  Expanded(
                    child: AnimationLimiter(
                      child: ListView.builder(
                        itemCount: controller.specialties.length, // Dummy item count
                        itemBuilder: (context, index) {
                          Speciality speciality = controller.specialties[index];
                          return AnimationConfiguration.staggeredList(
                            position: index,
                            child: SlideAnimation(
                              verticalOffset: 50.0,
                              child: FadeInAnimation(
                                  duration: Duration(milliseconds: 600),
                                  child: InkWell(
                                    onTap: () {
                                      controller.selectSpeciality(speciality);
                                    },
                                    child: Container(
                                      margin: EdgeInsets.symmetric(vertical: 6),
                                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: speciality.isSelected == true ? AppColor.primary : AppColor.background, width: 2),
                                        borderRadius: BorderRadius.circular(12),
                                        color: speciality.isSelected == true ? AppColor.primary.withOpacity(0.1) : AppColor.containerColor,
                                      ),
                                      child: Row(
                                        children: [
                                          Text(
                                            speciality.categoryName ?? '',
                                            style: AppTextStyle.bodyLarge.copyWith(
                                              color: AppColor.textOnTertiary,
                                            ),
                                          ),
                                          Spacer(),
                                          Container(
                                            width: 20.w,
                                            height: 20.h,
                                            decoration: BoxDecoration(
                                              border: Border.all(color: speciality.isSelected == true ? AppColor.primary : AppColor.TitleText, width: speciality.isSelected == true ? 7 : 1),
                                              shape: BoxShape.circle,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  )),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Button(
              'Continue',
              key: const ValueKey('btnContinue'),
              isLoading: state.isLoading,
              disabled: controller.selectedSpeciality == null ? true : false,
              onPressed: () => controller.nextStep(), // Example function call
              fullSize: true,
            ),
          ),
        ),
      ),
    );
  }
}
