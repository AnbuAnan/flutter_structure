import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:surgtest/app/common_widgets/network_image_loader.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/constants/images.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';

class MyLibraryView extends ConsumerStatefulWidget {
  const MyLibraryView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MyLibraryViewState();
}

class _MyLibraryViewState extends ConsumerState<MyLibraryView> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      child: Scaffold(
          body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child:
            // Center(
            //   child: SvgPicture.asset(Svgs.emptyLib, height: 270, width: 279),
            // )
            SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Your Courses",
                style: AppTextStyle.titleLarge.copyWith(fontWeight: FontWeightSemiBold, color: AppColor.textOnTertiary),
              ),

              // Modules
              gapH16,
              Column(
                children: List.generate(3, (index) => lesson()),
              ),
              gapH30,
            ],
          ),
        ),
      )),
    );
  }
}

class lesson extends StatelessWidget {
  const lesson({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NetworkImageLoader(
              height: 192.h,
              width: 343.w,
              borderRadius: BorderRadius.circular(12),
              fit: BoxFit.fill,
              image:
                  "https://s3-alpha-sig.figma.com/img/b56a/6a36/53893f9dc6708017fbdd1aa1971e13db?Expires=1714348800&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=HiWt0o4QhYYYGGrskQM3lkjkRw63kFt039y~lJlwI~yaqXiFUE7WjHqg1zwXTrb-Z7Wb9HgueaMgj9-x3wYQ~KsrAainadOr4wIco8KvZI8tUrtT92aER8lWxfXbI9qKjqxIYjmmJGQ~CvTzBTnAJBfUfP8FFkz18ZTPYwYsCdxFfs0c5qTUoMhOjd7cRayfYSNDlQFM2CtBzpdqfxQNyYc4xrcF-sZOPQqFnXKbZ6013L0Onfilyuoz5WBkdp97Rz3Mi-j4EjeTT9IlrgtBLaQ6PVeDvXhAENOa4~wsQXMIG2JM4JutQgLHYVGzu1n4qihh4HDFItmQ5ssAzSXTww__"),
          gapW8,
          Text(
            "Nephrology",
            style: AppTextStyle.bodyMedium.copyWith(fontWeight: FontWeightMedium, color: AppColor.textOnTertiary),
          ),
          gapW4,
          Text(
            "MCQ Bank",
            style: AppTextStyle.labelExtraSmall.copyWith(color: AppColor.caption),
          ),
          gapH4,
          Row(
            children: List.generate(
                3,
                (index) => Row(
                      children: [
                        Text(
                          '15 Topic | ',
                          style: AppTextStyle.labelMedium.copyWith(color: AppColor.caption, fontWeight: FontWeightMedium),
                        ),
                      ],
                    )),
          ),
          gapH4,
          Text(
            'View Course',
            style: AppTextStyle.button.copyWith(color: AppColor.primary),
          ),
          //gapH16,
          Divider(
            color: AppColor.containerColor,
            height: 33,
            thickness: 1,
          )
        ],
      ),
    );
  }
}
