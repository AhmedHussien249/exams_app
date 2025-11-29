import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextStyles {
  static TextStyle font20Black(BuildContext context) => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.textBlack,
  );
  static TextStyle font14GrayLight(BuildContext context) => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.textGrayLight,
  );
  static TextStyle font12GrayDark(BuildContext context) => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.textGrayDark,
  );
  static TextStyle font16White(BuildContext context) => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.textWhite,
  );
  static TextStyle font16Black(BuildContext context) => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.textBlack,
  );
  static TextStyle font18Black(BuildContext context) => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.textBlack,
  );
}
