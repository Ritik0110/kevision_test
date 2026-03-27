import 'package:flutter/material.dart';


class AppTextStyle {
  AppTextStyle._();

  static TextStyle get regularTS => TextStyle(
    fontFamily: "Roboto",
  );
  static TextStyle get mediumTS => TextStyle(
    fontWeight: FontWeight.w400,
  );
  static TextStyle get semiBoldTS => TextStyle(
    fontWeight: FontWeight.w600,
  );
  static TextStyle get boldTS => TextStyle(
    fontWeight: FontWeight.w700,
  );
}
