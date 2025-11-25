import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowItems extends StatelessWidget {
  const RowItems({super.key, required this.title, required this.imagePath});
  final String title;
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        horizontalSpace(24),
        Padding(
          padding: EdgeInsets.only(top: 30.h, bottom: 30.h),
          child: Image.network(imagePath, width: 50.w, height: 50.h),
        ),
        horizontalSpace(8),
        Padding(
          padding: EdgeInsets.only(top: 30.h, bottom: 30.h),
          child: Text(title, style: TextStyles.font16Black),
        ),
      ],
    );
  }
}
