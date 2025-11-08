import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowItems extends StatelessWidget {
  const RowItems({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(children: [
      horizontalSpace(24),
      Padding(
      padding:  EdgeInsets.only(top: 30.h,bottom: 30.h),
      child: Icon(Icons.language),
    ),
    horizontalSpace(8),
     Padding(
      padding: EdgeInsets.only(top:30.h,bottom: 30.h,),
      child: Text("Language",style: TextStyles.font16Black,),
    )]);
  }
}