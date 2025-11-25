import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearch extends StatelessWidget {
  const CustomSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      hintText: AppStrings.search,
      hintStyle: TextStyles.font14GrayLight,
      validator: (data) {},
      prefixIcon: Padding(
        padding: EdgeInsets.only(left: 16.w),
        child: Icon(Icons.search, size: 20.sp),
      ),
      borderRadius: BorderRadius.circular(20.r),
      contentPadding: EdgeInsets.all(16.r),
    );
  }
}
