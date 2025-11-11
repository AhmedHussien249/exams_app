
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/score_circle_widget.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/score_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ExamScoreScreen extends StatelessWidget {
  final int scorePercentage;
  final int correctAnswers;
  final int incorrectAnswers;

  const ExamScoreScreen({
    super.key,
    required this.scorePercentage,
    required this.correctAnswers,
    required this.incorrectAnswers,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: ColorsManager.textBlack,
            size: 20.sp,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          "Exam score", 
          style: TextStyles.font20Black,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            verticalSpace(24),
            Text(
              AppStrings.yourScore,
              style: TextStyles.font18Black,
            ),
            verticalSpace(32),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
                ScoreCircleWidget(scorePercentage: scorePercentage),
                horizontalSpace(24),
                
                Expanded(
                  child: ScoreDetailsWidget(
                    correctAnswers: correctAnswers,
                    incorrectAnswers: incorrectAnswers,
                  ),
                ),
              ],
            ),
            const Spacer(),
            
            AppTextButton(
              buttonText: AppStrings.showResults,
              textStyle: TextStyles.font16White,
              onPressed: () {
                // TODO: Add navigation to results details screen
              },
            ),
            verticalSpace(16),
            
            SizedBox(
              height: 50.h,
              child: OutlinedButton(
                onPressed: () {
                  // TODO: Add navigation to start exam again
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: ColorsManager.mainBlue, width: 1.5.w),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
                child: Text(
                  AppStrings.startAgain,
                  style: TextStyles.font16White.copyWith(
                    color: ColorsManager.mainBlue,
                    fontWeight: FontWeightHelper.medium,
                  ),
                ),
              ),
            ),
            verticalSpace(32),
          ],
        ),
      ),
    );
  }
}


