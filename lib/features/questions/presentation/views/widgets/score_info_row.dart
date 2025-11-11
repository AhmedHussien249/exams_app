// --- Helper widget for "Correct: (18)" row ---
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScoreInfoRow extends StatelessWidget {
  final String title;
  final int count;
  final Color color;

  const ScoreInfoRow({
    super.key,
    required this.title,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyles.font16Black.copyWith(
            color: title == AppStrings.incorrect
                ? ColorsManager.red
                : ColorsManager.textBlack,
          ),
        ),
        horizontalSpace(12),
        Container(
          width: 28.r,
          height: 28.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 1.5.w),
          ),
          child: Text(
            "$count",
            style: TextStyles.font12GrayDark.copyWith(
              color: color,
              fontWeight: FontWeightHelper.semiBold,
            ),
          ),
        ),
      ],
    );
  }
}
