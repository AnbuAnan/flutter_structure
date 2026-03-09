// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
// import 'package:surgtest/app/constants/app_sizes.dart';
// import 'package:surgtest/app/styles/colors.dart';
// import 'package:surgtest/app/styles/text_styles.dart';
// import 'package:surgtest/features/products/shared/statistics_graph_style2.dart';

// class TopicCard extends ConsumerWidget {

  


//   const TopicCard({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Container(
//         margin: EdgeInsets.symmetric(vertical: 10),
//         width: double.infinity,
//         padding: EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: AppColor.cF5F5F5,
//           border: Border.all(color: AppColor.cE5E5E5, width: 1),
//           borderRadius: BorderRadius.circular(12.r),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 SizedBox(
//                   width: 285.w,
//                   child: AutoSizeText(topicName, style: AppTextStyle.headlineSmall.copyWith(color: AppColor.c1A1A1A), maxLines: 2, maxFontSize: 16, minFontSize: 16),
//                 ),
//                 Spacer(),
//                 coursePurchased
//                     ? Padding(
//                         padding: const EdgeInsets.only(top: 8),
//                         child: IconButton(
//                           icon: Icon(MdiIcons.dotsVertical, color: AppColor.c1A1A1A, size: 20),
//                           onPressed: () {
//                             quickTest();
//                           },
//                         ),
//                       )
//                     : SizedBox.shrink()
//               ],
//             ),
//             gapH12,
//             IntrinsicHeight(
//               child: Row(
//                 children: [
//                   Text(
//                     '$subTopicCount Sub-topics',
//                     style: AppTextStyle.labelSmall.copyWith(color: AppColor.c666666),
//                   ),
//                   SizedBox(height: 16, child: VerticalDivider(thickness: 0.7, width: 20.w, color: AppColor.c1A1A1A)),
//                   Text(
//                     '$questionCount Questions',
//                     style: AppTextStyle.labelSmall.copyWith(color: AppColor.c666666),
//                   ),
//                 ],
//               ),
//             ),
//             gapH8,
//             coursePurchased ? StatisticsGraphsStyle2(correct: correct, wrong: wrong, skip: skip) : SizedBox.shrink()
//           ],
//         ));
//   }
// }
