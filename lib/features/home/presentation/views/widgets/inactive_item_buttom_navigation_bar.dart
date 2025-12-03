import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InActiveItem extends StatelessWidget {
  const InActiveItem({super.key, required this.icon, required this.name});
  final String name;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: ColorsManager.textGrayLight),
        verticalSpace(context, 4),
        Text(
          name,
          style: TextStyles.font14GrayLight(context).copyWith(fontSize: 12.sp),
        ),
      ],
    );
  }
}
