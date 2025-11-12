import 'package:exams_app/features/exam_tab/presentation/views/widgets/custom_tap_exam_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListViewTapExamBuilder extends StatelessWidget {
  const ListViewTapExamBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(top: 16.h),
          child: CustomTapExamItem(
            title: "Exam Title $index",
            description: "Description for Exam $index",
            image: "image_path",
            from: "1.00",
            to: "2.00",
            duration: "30",
          ),
        );
      },
    );
  }
}
