import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:readmore/readmore.dart';
import 'package:surgtest/app/common_widgets/button.dart';
import 'package:surgtest/app/common_widgets/network_image_loader.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';
import 'package:surgtest/features/products/mcq/view/mcq_controller.dart';
import 'package:surgtest/features/products/shared/statistics_graph_style1.dart';
import 'package:surgtest/features/products/shared/statistics_graph_style2.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/services/dialog_service/alert_response.dart';

class McqView extends ConsumerStatefulWidget {
  const McqView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _McqViewState();
}

class _McqViewState extends ConsumerState<McqView> {
  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(mcqControllerProvider.notifier);
    final state = ref.watch(mcqControllerProvider);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 56.h,
        leading: IconButton(onPressed: () => navigationService.pop(), splashRadius: 1, icon: Icon(MdiIcons.arrowLeft, size: 24)),
      ),
      body: PopScope(
          child: SafeArea(
              child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //* Image and Heading
              ///
              ///
              ///
              ///
              gapH8,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NetworkImageLoader(
                      width: 132.w,
                      height: 132.h,
                      fit: BoxFit.fill,
                      borderRadius: BorderRadius.circular(12.r),
                      image:
                          "https://s3-alpha-sig.figma.com/img/a2ca/d1ac/2565c1c4bd0b5c129153d8a821caf595?Expires=1714953600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=NcSZdR3lrc-woBbUETslZteQp6M9s1~NsiBnrFL1u~CXvYQu6GmbaxGWo8skXBtjDFey9i9lFFJbtYJWTV21QPUh~ofodwIKSXhTcEPhLmBfKoCDef1a4Y5Eh1MX3abnZJdUIncWD~CyR9k2DrcmzuzwdWkrpaToP2ebmPZ330jgena8Mxi0VMAI7Q54LdzRNsrlJR-r7cn7KywBdQpBwV-SYXUwaLdI4PvoFMeGT4ptUi-ipV9cvBZfbiCrl5qFT7HIYoJsYkmTHBfgauiwIXyRjWLAV-pu7UBQImOa2e6OTlHs8wmxTRWnoMi4W8c7gbnuzOENAyHwWS2698oeow__"),
                  gapW12,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("MCQ BANK", style: AppTextStyle.labelExtraSmall.copyWith(color: AppColor.c666666)),
                      SizedBox(
                        width: 198.w,
                        height: 112.h,
                        child: AutoSizeText('General Medicine', style: AppTextStyle.headlineSmall.copyWith(color: AppColor.c1A1A1A), maxLines: 4, maxFontSize: 24, minFontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),

              //* Description
              ///
              ///
              ///
              ///
              gapH12,
              ReadMoreText(
                'Welcome to your 100 day, interactive journey to master the Harrison’s textbook Welcome to your 100 day, interactive journey to master the Harrison’s textbook',
                trimMode: TrimMode.Line,
                trimLines: 2,
                trimCollapsedText: ' Show more',
                trimExpandedText: ' Show less',
                preDataTextStyle: AppTextStyle.button.copyWith(fontWeight: FontWeightRegular, color: AppColor.c666666, overflow: TextOverflow.clip),
                moreStyle: AppTextStyle.bodyMedium.copyWith(fontWeight: FontWeightMedium, color: AppColor.c1A1A1A),
                style: AppTextStyle.button.copyWith(fontWeight: FontWeightRegular, color: AppColor.c666666, overflow: TextOverflow.clip),
                lessStyle: AppTextStyle.bodyMedium.copyWith(fontWeight: FontWeightMedium, color: AppColor.c1A1A1A),
              ),

              //* Topics & sub topic && Question
              ///
              ///
              ///
              ///
              gapH16,
              Row(
                children: List.generate(
                    3,
                    (index) => Row(
                          children: [
                            Text(
                              '15 Topic',
                              style: AppTextStyle.labelMedium.copyWith(color: AppColor.caption, fontWeight: FontWeightMedium),
                            ),
                            gapW10,
                            Text(
                              '|',
                              style: AppTextStyle.labelMedium.copyWith(color: AppColor.caption, fontWeight: FontWeightMedium),
                            ),
                            gapW10,
                          ],
                        )),
              ),

              //* statistics Bar
              ///
              ///
              ///
              ///
              gapH8,
              StatisticsGraphsStyle1(correct: 9999, wrong: 9999, skip: 9999),
              gapH24,
              Row(
                children: [
                  Button.outline("Start Free Trail", key: ValueKey("btntrail"), onPressed: () {
                    dialogService.showBottomSheet(
                        showCloseIcon: false,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              gapH10,
                              Text(
                                "Start Free Trial",
                                style: AppTextStyle.titleLarge.copyWith(fontWeight: FontWeightSemiBold, color: AppColor.c1A1A1A),
                              ),
                              gapHcustom(11),
                              Text(
                                "Start your trial and explore the course with limited access for the next 24 hours. Happy\nlearning!",
                                style: AppTextStyle.bodyMedium.copyWith(fontWeight: FontWeightMedium, color: AppColor.c666666),
                              ),
                              gapHcustom(18),
                              Button("Continue", key: ValueKey('btncontinue'), onPressed: () => dialogService.dialogComplete(AlertResponse(status: true))),
                              gapH5,
                            ],
                          ),
                        ));
                  }, fullSize: false),
                  gapW12,
                  Button("Buy Now", key: ValueKey("btnbuynow"), onPressed: () {}, fullSize: false),
                  Spacer(),
                  SizedBox(height: 40.h, width: 52.w, child: Button.outline("", icon: Icon(MdiIcons.cartPlus, color: AppColor.primary), key: ValueKey("btntcart"), onPressed: () {}, fullSize: false)),
                ],
              ),
              //* Start Test Button
              ///
              ///
              ///
              ///
              gapH24,
              Button("Start Test", key: ValueKey("btnstartbutton"), onPressed: () {}),
              gapH16,
              //* Link Text
              ///
              ///
              ///
              ///
              Center(
                child: Text.rich(TextSpan(children: [
                  TextSpan(text: "Free Trial Expires in 22h:35m  "),
                  TextSpan(text: "Upgrade", style: AppTextStyle.button.copyWith(color: AppColor.primary, decoration: TextDecoration.underline)),
                ])),
              ),

              gapH16,
              Divider(color: AppColor.cE5E5E5, thickness: 1, height: 0),

              //* Topcis and SubTopic List
              ///
              ///
              ///
              ///
              gapH16,
              Text('12 Topics', style: AppTextStyle.titleSmall),
              gapH8,
              ListView.builder(
                itemBuilder: (context, index) {
                  TopicText ex = controller.example[index];
                  return Column(
                    children: [
                      InkWell(
                          overlayColor: MaterialStatePropertyAll(AppColor.background),
                          onTap: () => setState(() {
                                ex.isExpanded = !ex.isExpanded;
                              }),
                          child: _TopicCard('2. Pharmacology, Poisoning & Envenomation', 23, 200, 87, 45, 78, true, controller)),
                      if (ex.isExpanded)
                        Container(
                          decoration: BoxDecoration(border: Border(left: BorderSide(color: AppColor.cE5E5E5, width: 1))),
                          margin: EdgeInsets.only(left: 16),
                          child: ListView.builder(
                            itemCount: 7,
                            shrinkWrap: true,
                            physics: ClampingScrollPhysics(),
                            primary: false,
                            itemBuilder: (context, index) {
                              return _subTopicCard('2.1 Principles of Clinical Pharmacology', 23, 95, 23, 111, true, controller);
                            },
                          ),
                        ),
                    ],
                  );
                },
                primary: false,
                shrinkWrap: true,
                itemCount: controller.example.length,
              )
            ],
          ),
        ),
      ))),
    );
  }

  Widget _subTopicCard(String subTopicName, int questionCount, int correct, int wrong, int skip, bool coursePurchased, McqController controller) {
    return Row(
      children: [
        Container(
          width: 16.w,
          height: 1.h,
          color: AppColor.cE5E5E5,
        ),
        Flexible(
          child: Container(
              margin: EdgeInsets.only(top: 5.h, bottom: 5.h),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColor.background,
                border: Border.all(color: AppColor.cE5E5E5, width: 1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 250.w,
                        child: AutoSizeText(
                          "2.2 Heavy metal poisoning",
                          style: AppTextStyle.headlineSmall.copyWith(color: AppColor.c1A1A1A),
                          wrapWords: true,
                          softWrap: true,
                          maxLines: 2,
                          maxFontSize: 16,
                          minFontSize: 16,
                        ),
                      ),
                      coursePurchased
                          ? IconButton(
                              icon: Icon(MdiIcons.dotsVertical, color: AppColor.c1A1A1A, size: 16),
                              onPressed: () {
                                quickTest(subTopicName, 0, questionCount, correct, wrong, skip, false, controller);
                              },
                            )
                          : Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Icon(
                                MdiIcons.lockOutline,
                                size: 16,
                                color: AppColor.c808080,
                              ),
                            )
                    ],
                  ),
                  coursePurchased ? SizedBox.shrink() : gapH12,
                  Text(
                    '$questionCount Question In this chapter',
                    style: AppTextStyle.labelSmall.copyWith(color: AppColor.c666666),
                  ),
                  coursePurchased ? gapH8 : SizedBox.shrink(),
                  coursePurchased ? StatisticsGraphsStyle2(correct: correct, wrong: wrong, skip: skip) : SizedBox.shrink()
                ],
              )),
        ),
      ],
    );
  }

  Widget _TopicCard(String topicName, int subTopicCount, int questionCount, int correct, int wrong, int skip, bool coursePurchased, McqController controller) {
    return Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        width: double.infinity,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColor.cF5F5F5,
          border: Border.all(color: AppColor.cE5E5E5, width: 1),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 285.w,
                  child: AutoSizeText(
                    topicName,
                    style: AppTextStyle.headlineSmall.copyWith(color: AppColor.c1A1A1A),
                    maxLines: 2,
                    maxFontSize: 16,
                    minFontSize: 16,
                  ),
                ),
                Spacer(),
                coursePurchased
                    ? Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: IconButton(
                          icon: Icon(MdiIcons.dotsVertical, color: AppColor.c1A1A1A, size: 20),
                          onPressed: () {
                            quickTest(topicName, subTopicCount, questionCount, correct, wrong, skip, true, controller);
                          },
                        ),
                      )
                    : SizedBox.shrink()
              ],
            ),
            gapH12,
            IntrinsicHeight(
              child: Row(
                children: [
                  Text(
                    '$subTopicCount Sub-topics',
                    style: AppTextStyle.labelSmall.copyWith(color: AppColor.c666666),
                  ),
                  SizedBox(height: 16, child: VerticalDivider(thickness: 0.7, width: 20.w, color: AppColor.c1A1A1A)),
                  Text(
                    '$questionCount Questions',
                    style: AppTextStyle.labelSmall.copyWith(color: AppColor.c666666),
                  ),
                ],
              ),
            ),
            gapH8,
            coursePurchased ? StatisticsGraphsStyle2(correct: correct, wrong: wrong, skip: skip) : SizedBox.shrink()
          ],
        ));
  }

  Future<AlertResponse>? quickTest(String title, int subTopicCount, int questionCount, int correct, int wrong, int skip, bool isTopic, McqController controller) {
    return dialogService.showBottomSheet(
        showCloseIcon: false,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              bottomSheetCard(title, isTopic, correct, wrong, skip, questionCount: questionCount, subtopicCount: subTopicCount),
              ListView.builder(
                primary: false,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 6,
                itemBuilder: (BuildContext context, int index) {
                  TopicText vv = controller.example[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      children: [
                        Text(
                          vv.name,
                          style: AppTextStyle.bodyLarge.copyWith(
                            color: AppColor.textOnTertiary,
                          ),
                        ),
                        Spacer(),
                        Container(
                          width: 20.w,
                          height: 20.h,
                          decoration: BoxDecoration(
                            border: Border.all(color: vv.isExpanded == true ? AppColor.primary : AppColor.TitleText, width: vv.isExpanded == true ? 7 : 1),
                            shape: BoxShape.circle,
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
              gapH8,
              Row(
                children: [
                  Expanded(
                    child: Button(
                      "Start Practicing",
                      key: ValueKey('btnstartracticing'),
                      onPressed: () {},
                      fullSize: false,
                    ),
                  ),
                  gapW12,
                  Expanded(
                    child: Button(
                      "Take a Test",
                      key: ValueKey('btntakerest'),
                      onPressed: () {},
                      fullSize: false,
                    ),
                  )
                ],
              )
            ],
          ),
        ));
  }
}

Widget bottomSheetCard(String title, bool isTopic, int correct, int wrong, int skip, {int? subtopicCount, int? questionCount}) {
  return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      width: double.infinity,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColor.cF5F5F5,
        border: Border.all(color: AppColor.cE5E5E5, width: 1),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 285.w,
            child: AutoSizeText(title, style: AppTextStyle.headlineSmall.copyWith(color: AppColor.c1A1A1A), maxLines: 2, maxFontSize: 16, minFontSize: 16),
          ),
          gapH12,
          isTopic
              ? IntrinsicHeight(
                  child: Row(
                    children: [
                      Text(
                        '$subtopicCount Sub-topics',
                        style: AppTextStyle.labelSmall.copyWith(color: AppColor.c666666),
                      ),
                      SizedBox(height: 16, child: VerticalDivider(thickness: 0.7, width: 20.w, color: AppColor.c1A1A1A)),
                      Text(
                        '$questionCount Questions',
                        style: AppTextStyle.labelSmall.copyWith(color: AppColor.c666666),
                      ),
                    ],
                  ),
                )
              : Text(
                  '$questionCount Question In this chapter',
                  style: AppTextStyle.labelSmall.copyWith(color: AppColor.c666666),
                ),
          gapH8,
          StatisticsGraphsStyle2(correct: correct, wrong: wrong, skip: skip)
        ],
      ));
}
