import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/constants/images.dart';
import 'package:flutter_svg/svg.dart';
import 'package:surgtest/app/styles/text_styles.dart';

class OfflinePage extends ConsumerWidget {
  const OfflinePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 38),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image.asset(Images.offline, height: 300),
              // gapHcustom(16),
              // Text('You are offline', style: AppTextStyle.displayMedium),
              // gapHcustom(8),
              // Text('Changing your connection or resetting your internet might help', textAlign: TextAlign.center, style: AppTextStyle.bodyMedium.copyWith(color: const Color(0xff666666))),
              // gapH40,
              // SizedBox(
              //   height: 45,
              //   width: 150,
              //   child: Button(
              //     'Retry',
              //     borderColor: const Color(0xff2D3090),
              //     icon: SvgPicture.asset(
              //       Images.icon_refresh,
              //       height: 12,
              //       theme: SvgTheme(currentColor: Color(0xff2D3090)),
              //     ),
              //     iconAlignment: Alignment.centerLeft,
              //     textStyle: AppTextStyle.bodyMedium.copyWith(color: const Color(0xff2D3090)),
              //     color: Colors.white,
              //     key: const ValueKey('btnShareData'),
              //     onPressed: () async {
              //       networkService.checkInternet();
              //     },
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
