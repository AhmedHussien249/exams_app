import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionProgressIndicator extends StatelessWidget {
  final int currentPage;
  final int totalQuestions;

  const QuestionProgressIndicator({
    Key? key,
    required this.currentPage,
    required this.totalQuestions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final progress = (currentPage + 1) / totalQuestions;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Question ${currentPage + 1} of $totalQuestions",
              style: TextStyles.font14GrayLight.copyWith(
                color: ColorsManager.textGrayDark,
              ),
            ),
          ],
        ),
        verticalSpace(8),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[200],
          color: ColorsManager.mainBlue,
          minHeight: 6.h,
        ),
      ],
    );
  }
}