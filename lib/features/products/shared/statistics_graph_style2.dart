import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';

class StatisticsGraphsStyle2 extends StatelessWidget {
  final int correct;
  final int wrong;
  final int skip;

  const StatisticsGraphsStyle2({
    Key? key,
    required this.correct,
    required this.wrong,
    required this.skip,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int total = correct + wrong + skip;
    double correctFraction = total > 0 ? correct / total : 0;
    double wrongFraction = total > 0 ? wrong / total : 0;
    double skipFraction = total > 0 ? skip / total : 0;

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Row(
            children: <Widget>[
              Expanded(
                flex: (correctFraction * 100).toInt(),
                child: Container(
                  height: 6.h,
                  color: AppColor.c71DE7C,
                ),
              ),
              Expanded(
                flex: (wrongFraction * 100).toInt(),
                child: Container(
                  height: 6.h,
                  color: AppColor.cF04848,
                ),
              ),
              Expanded(
                flex: (skipFraction * 100).toInt(),
                child: Container(
                  height: 6.h,
                  color: AppColor.cB2B2B2,
                ),
              ),
            ],
          ),
        ),
        gapH8,
        SizedBox(
          child: IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
                _placeHolder(correct, AppColor.c71DE7C, "Correct"),
                SizedBox(height: 34.h, child: VerticalDivider(color: AppColor.cE5E5E5, thickness: 2)),
                _placeHolder(wrong, AppColor.cF04848, "Wrong"),
                SizedBox(height: 34.h, child: VerticalDivider(color: AppColor.cE5E5E5, thickness: 2)),
                _placeHolder(skip, AppColor.cB2B2B2, "Not Answered"),
               
              ],
            ),
          ),
        ),
      ],
    );
  }

  static Widget _placeHolder(int count, Color placeHoldercolor, String placeHolderText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 12.h,
              width: 4.w,
              decoration: BoxDecoration(color: placeHoldercolor, borderRadius: BorderRadius.circular(12)),
            ),
            gapW4,
            Text(
              '$placeHolderText',
              style: AppTextStyle.labelSmall.copyWith(color: AppColor.c1A1A1A),
            ),
          ],
        ),
        Text(
          NumberFormat.decimalPattern().format(count),
          style: AppTextStyle.labelSmall.copyWith(color: AppColor.c1A1A1A, fontWeight: FontWeightMedium),
        ),
      ],
    );
  }
}
