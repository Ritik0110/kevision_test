import 'package:flutter/material.dart';

import '../../utils/style_utils.dart';

class CustomText {
  CustomText._();

  static Text regularText({
    required String title,
    required double fontSize,
    Color? color,
    int maxLines = 2,
    bool isCenter = true,
  }) {
    return Text(
      title,
      maxLines: maxLines,
      textAlign: isCenter ? TextAlign.center : TextAlign.start,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyle.regularTS.copyWith(fontSize: fontSize, color: color),
    );
  }

  static Text mediumText({
    required String title,
    int maxLines = 2,
    required double fontSize,
    Color? color,
    bool isCenter = true,
  }) {
    return Text(
      title,
      maxLines: maxLines,
      textAlign: isCenter ? TextAlign.center : TextAlign.start,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyle.mediumTS.copyWith(
        fontSize: fontSize,
        color: color,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  static Text semiBoldText({
    required String title,
    required double fontSize,
    Color? color,
    int maxLines = 2,
    bool isCenter = true,
  }) {
    return Text(
      title,
      maxLines: maxLines,
      textAlign: isCenter ? TextAlign.center : TextAlign.start,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyle.semiBoldTS.copyWith(fontSize: fontSize, color: color),
    );
  }

  static Text boldText({
    required String title,
    required double fontSize,
    Color? color,
    int maxLines = 2,
    bool isCenter = true,
  }) {
    return Text(
      title,
      maxLines: maxLines,
      textAlign: isCenter ? TextAlign.center : TextAlign.start,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyle.boldTS.copyWith(fontSize: fontSize, color: color),
    );
  }

  // static customRichText(
  //     {required String header,
  //     required String value,
  //     Color? color,
  //     int? maxLine,
  //     Function()? onTap,
  //     bool underLine = false}) {
  //   return InkWell(
  //     onTap: onTap,
  //     child: Tooltip(
  //       message: "Hello We have done",
  //       exitDuration: Duration(milliseconds: 500),
  //       child: RichText(
  //           maxLines: maxLine,
  //           softWrap: true,
  //           //overflow: TextOverflow.ellipsis,
  //           text: TextSpan(children: [
  //             TextSpan(
  //                 text: "$header\n",
  //                 style: AppTextStyle.regularTS.copyWith(
  //                     fontSize: 14,
  //                     color: ColorUtils.blackLabel.withOpacity(0.7))),
  //             TextSpan(
  //                 text: value,
  //                 style: AppTextStyle.semiBoldTS.copyWith(
  //                     fontSize: 16,
  //                     color: color ?? ColorUtils.blackLabel,
  //                     decoration: underLine
  //                         ? TextDecoration.underline
  //                         : TextDecoration.none)),
  //           ])),
  //     ),
  //   );
  // }

  static Column customRichText({
    required String header,
    String? value,
    bool headerBlack = false,
    bool valueBlack = false,
    Color? headCol,
    double headFont = 16,
    double valueFont = 12,
    Color? valueCol,
    int? maxLine,
    bool boldHeader = false,
    bool boldVal = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        boldHeader
            ? CustomText.semiBoldText(
                title: header,
                fontSize: headFont,
                isCenter: false,
                )
            : CustomText.mediumText(
                title: header,
                fontSize: headFont,
                isCenter: false,
              ),
        if (value != null && !boldVal)
          Text(
            value,
            maxLines: maxLine,
            softWrap: true,
            style: AppTextStyle.regularTS.copyWith(
              fontSize: valueFont,
              ),
          ),
        if (value != null && boldVal)
          Text(
            value,
            maxLines: maxLine,
            softWrap: true,
            style: AppTextStyle.semiBoldTS.copyWith(
              fontSize: valueFont,
              ),
          ),
      ],
    );
  }
}
