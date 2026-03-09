// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';

TextStyle _buttonTextStyle = AppTextStyle.bodyMedium.copyWith(color: Colors.white);
TextStyle _outlineTextStyle = AppTextStyle.bodyMedium.copyWith(color: AppColor.primary);
TextStyle _disabledTextStyle = AppTextStyle.bodyMedium.copyWith(color: AppColor.textOnSecondary);

class Button extends StatelessWidget {
  final Key key;
  final String text;
  TextStyle? textStyle;
  final EdgeInsets? padding;
  final double? width;
  final double height;
  final VoidCallback onPressed;
  final Color color;
  final Color borderColor;
  final BorderRadius? borderRadius;
  final bool disabled;
  Widget? icon = Container();
  Alignment? iconAlignment;
  bool isLoading = false;
  bool fullSize = true;

  bool isOutline = false;

  Button(this.text,
      {required this.key,
      this.textStyle,
      this.width = 105,
      this.height = 44,
      required this.onPressed,
      this.color = AppColor.primary,
      this.borderColor = AppColor.primary,
      this.borderRadius,
      this.disabled = false,
      this.isLoading = false,
      this.fullSize = true,
      this.icon,
      this.padding,
      this.iconAlignment});

  Button.outline(this.text,
      {required this.key,
      this.textStyle,
      this.width = 105,
      this.height = 44,
      required this.onPressed,
      this.color = AppColor.background,
      this.borderColor = AppColor.primary,
      this.borderRadius,
      this.disabled = false,
      this.fullSize = true,
      this.icon,
      this.padding,
      this.iconAlignment}) {
    isOutline = true;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height.h,
      width: fullSize ? double.infinity : null,
      child: MaterialButton(
        key: key,
        height: height.h,
        onPressed: () {
          if (disabled == true) {
            return;
          }
          onPressed();
        },
        materialTapTargetSize: MaterialTapTargetSize.padded,
        color: disabled ? AppColor.secondary : color,
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
        hoverElevation: 0,
        focusElevation: 0,
        disabledElevation: 0,
        highlightElevation: 0,
        elevation: 0.0,
        shape: RoundedRectangleBorder(
          side: isOutline ? BorderSide(color: AppColor.primary, width: 1.0) : BorderSide(color: AppColor.secondary, width: 1.0),
          borderRadius: borderRadius ?? BorderRadius.all(Radius.circular(12.r)),
        ),
        child: isLoading
            ? const SizedBox(width: 15, height: 15, child: CupertinoActivityIndicator(color: Colors.white))
            : icon == null
                ? Text(
                    text,
                    style: textStyle ??
                        (disabled
                            ? _disabledTextStyle
                            : isOutline
                                ? _outlineTextStyle
                                : _buttonTextStyle),
                    maxLines: 1,
                    overflow: TextOverflow.fade,
                  )
                : Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    textDirection: iconAlignment == Alignment.centerRight ? TextDirection.rtl : TextDirection.ltr,
                    children: [
                      icon ?? Container(),
                      Text(
                        text,
                        style: textStyle ??
                            (disabled
                                ? _disabledTextStyle
                                : isOutline
                                    ? _outlineTextStyle
                                    : _buttonTextStyle),
                        maxLines: 1,
                        overflow: TextOverflow.fade,
                      )
                    ],
                  ),
      ),
    );
  }
}
