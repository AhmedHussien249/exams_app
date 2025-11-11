// --- Helper widget for the animated circle ---
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/score_circle_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScoreCircleWidget extends StatelessWidget {
  const ScoreCircleWidget({super.key, required this.scorePercentage});

  final int scorePercentage;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150.w,
      height: 150.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(150.w, 150.h),
            painter: ScoreCirclePainter(
              scorePercentage: scorePercentage,
              correctColor: ColorsManager.mainBlue,
              incorrectColor: ColorsManager.red,
              trackColor: ColorsManager.mainBlue.withOpacity(0.1),
            ),
          ),

          Text(
            "$scorePercentage%",
            style: TextStyles.font20Black.copyWith(
              fontSize: 32.sp,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
        ],
      ),
    );
  }
}
