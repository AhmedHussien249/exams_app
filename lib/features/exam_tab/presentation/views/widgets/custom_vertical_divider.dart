import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomVerticalDivider extends StatelessWidget {
  const CustomVerticalDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
                  width: 1.w,
                  height: 20.h,
                  color: ColorsManager.textGrayLight,
                );
  }
}