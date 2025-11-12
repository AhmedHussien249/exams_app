import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_title.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/list_view_exam_tap_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamTapViewBody extends StatelessWidget {
  const ExamTapViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(20.h),
            CustomAppBarr(title: "Languages"),
            verticalSpace(40.h),
            CustomTitle(title: "English"),
            verticalSpace(24.h),
            Expanded(child: ListViewTapExamBuilder()),
          ],
        ),
      ),
    );
  }
}
