import 'package:flutter/material.dart';
import 'custom_text.dart';

class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
    required this.textLabel,
    this.onPressed,
    this.fontSize = 18,
    this.btnBox,
    this.padding = false,
    this.btnHeight = 50,
    this.buttonColor,
    this.txtCol,
    this.rounded = 10,
    this.elevation = 1,
    required this.btnWidth,
    this.borderCol = false,
    this.boldCol = false,
  });
  final String textLabel;
  final Function()? onPressed;
  final double btnWidth;
  final double fontSize;
  final double btnHeight;
  final Widget? btnBox;
  final bool padding;
  final double rounded;
  final Color? txtCol;
  final Color? buttonColor;
  final bool borderCol;
  final double elevation;
  final bool boldCol;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: padding
          ? const EdgeInsets.symmetric(horizontal: 14, vertical: 10)
          : EdgeInsets.zero,
      child: MaterialButton(
        onPressed: onPressed,
        height: btnHeight,
        elevation: elevation,
        minWidth: btnWidth,
        color: buttonColor,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(rounded),
          side: BorderSide(
            color: borderCol
                ? txtCol ?? Colors.transparent
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child:
            btnBox ??
            (boldCol
                ? CustomText.boldText(
                    title: textLabel,
                    fontSize: fontSize,
                    color: txtCol,
                  )
                : CustomText.mediumText(
                    title: textLabel,
                    fontSize: fontSize,
                    color: txtCol,
                  )),
      ),
    );
  }
}
