import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:flutter/material.dart';

class TextStyles {
  static TextStyle font20Black(BuildContext context) => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.textBlack,
  );
  static TextStyle font14GrayLight(BuildContext context) => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.textGrayLight,
  );
  static TextStyle font12GrayDark(BuildContext context) => const TextStyle(
    fontSize: 12,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.textGrayDark,
  );
  static TextStyle font16White(BuildContext context) => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.textWhite,
  );
  static TextStyle font16Black(BuildContext context) => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.textBlack,
  );
  static TextStyle font18Black(BuildContext context) => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.textBlack,
  );
}
