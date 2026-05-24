import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/constants/colors.dart';
import 'package:next_gen/app/modules/common/constants/ui_constants.dart';
import 'package:next_gen/app/modules/common/styles/styles.dart';

class PrimaryButton extends GetView {
  const   PrimaryButton(
      {Key? key,
      required this.onPressed,
      this.text = "Primary Button",
      this.isEnabled = true,
      this.isNegativeButton = false,
      this.width,
      this.height,
      this.bgColor = blue,
      this.textColor = white,
      this.disabledColor = blueLight,
      this.border,
      this.borderRadius = 6,
      this.textStyle,
      this.padding = const EdgeInsets.all(10),
      this.suffixIcon = const SizedBox.shrink(),
      this.mainAxisAlignment = MainAxisAlignment.center,
      this.prefixIcon = const SizedBox.shrink()})
      : super(key: key);

  final void Function() onPressed;
  final String text;
  final Widget suffixIcon;
  final bool isEnabled;
  final bool isNegativeButton;
  final double? width;
  final double? height;
  final Color? bgColor, textColor, disabledColor;
  final BoxBorder? border;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final Widget prefixIcon;
  final MainAxisAlignment mainAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? BUTTON_HEIGHT,
      width: width,
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius),
        onTap: () => isEnabled ? onPressed() : () {},
        child: Container(
            alignment: Alignment.center,
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              border: isEnabled ? border : null,
              color: (isEnabled
                  ? isNegativeButton
                      ? white
                      : bgColor
                  : disabledColor),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              prefixIcon,
              if (mainAxisAlignment == MainAxisAlignment.start)
                const SizedBox(
                  width: kWidth10,
                ),
              suffixIcon,
              Text(text,
                  style: textStyle ??
                      textWith14FontW500(isNegativeButton
                          ? (textColor ?? textPrimary)
                          : textColor ?? white))
            ])),
      ),
    );
  }
}
