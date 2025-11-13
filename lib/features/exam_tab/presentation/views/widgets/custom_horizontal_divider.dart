import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomHorizontalDivider extends StatelessWidget {
  const CustomHorizontalDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      radius: BorderRadius.circular(.5.r),
      color: Color(0xffCCD7EB),
      thickness: 1,
    );
  }
}
