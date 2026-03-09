import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/constants/images.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';
import 'package:surgtest/features/auth/view/specialty/select_specialty_view.dart';
import 'package:surgtest/features/dashboard/explore/view/home_view.dart';
import 'package:surgtest/features/dashboard/library/view/my_library_view.dart';
import 'package:surgtest/features/profile/view/profile_view.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/router.dart';

class DashboardView extends ConsumerStatefulWidget {
  const DashboardView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DashboardViewState();
}

class _DashboardViewState extends ConsumerState<DashboardView> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (didPop) {
        print(didPop);
      },
      // TODO
      // PRESS AGAIN TO QUIET APP
      canPop: true,
      child: Scaffold(
        appBar: AppBar(
          bottom: PreferredSize(
              preferredSize: Size(double.infinity, 0),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                color: AppColor.background,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(Svgs.surgtestIconSvg, height: 38.h, width: 26.sp),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text('Medicine',
                                style: AppTextStyle.titleMedium.copyWith(
                                  fontWeight: FontWeightMedium,
                                  color: AppColor.TitleText,
                                )),
                            gapW4,
                            GestureDetector(
                                onTap: () => navigationService.pushNamed(Routes.select_Speciality, arguments: SelectSpecialityViewNavigation.dashbaord), child: Icon(MdiIcons.chevronDown, size: 22, color: AppColor.icon)),
                          ],
                        ),
                        Text(
                          'General',
                          style: AppTextStyle.labelSmall.copyWith(color: AppColor.TextLight),
                        ),
                      ],
                    ),
                    Spacer(),
                    IconButton(
                        onPressed: () {},
                        splashColor: Colors.transparent,
                        splashRadius: 1,
                        icon: Icon(
                          MdiIcons.cartOutline,
                          color: AppColor.icon2,
                          size: 23,
                          weight: 0.1,
                        )),
                    IconButton(onPressed: () {}, icon: Icon(MdiIcons.bellOutline, color: AppColor.icon2, size: 24, weight: 0.1)),
                  ],
                ),
              )),
        ),
        backgroundColor: AppColor.background,
        body: SafeArea(
            child: PersistentTabView(
          avoidBottomPadding: true,
          navBarHeight: 68,
          stateManagement: true,
          handleAndroidBackButtonPress: false,
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          floatingActionButton: Container(height: 2, decoration: BoxDecoration(border: Border(top: BorderSide(color: AppColor.containerColor.withOpacity(0.9), width: 1.5)))),
          backgroundColor: AppColor.background,
          onTabChanged: (value) {
            setState(() {
              index = value;
            });
          },
          tabs: [
            PersistentTabConfig(
                screen: HomeView(),
                item: ItemConfig(
                    icon: Chip(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      label: Icon(MdiIcons.menu, color: index == 0 ? Colors.white : AppColor.buttonColor),
                      backgroundColor: index == 0 ? AppColor.primary : AppColor.background,
                    ),
                    title: "Explore",
                    activeForegroundColor: AppColor.primary,
                    inactiveForegroundColor: AppColor.buttonColor)),
            PersistentTabConfig(
                screen: MyLibraryView(),
                item: ItemConfig(
                    icon: Chip(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      label: Icon(MdiIcons.libraryOutline, color: index == 1 ? Colors.white : AppColor.buttonColor),
                      backgroundColor: index == 1 ? AppColor.primary : AppColor.background,
                    ),
                    title: "MY LIBRARY",
                    activeForegroundColor: AppColor.primary,
                    inactiveForegroundColor: AppColor.buttonColor)),
            PersistentTabConfig(
                screen: ProfileView(),
                item: ItemConfig(
                    icon: Chip(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      label: Icon(MdiIcons.accountGroupOutline, color: index == 2 ? Colors.white : AppColor.buttonColor),
                      backgroundColor: index == 2 ? AppColor.primary : AppColor.background,
                    ),
                    title: "PROFILE",
                    activeForegroundColor: AppColor.primary,
                    inactiveForegroundColor: AppColor.buttonColor)),
          ],
          navBarBuilder: (navBarConfig) => Style1BottomNavBar(
            navBarConfig: navBarConfig,
          ),
        )),
      ),
    );
  }
}
