import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/score_circle_widget.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/score_details_widget.dart';
import 'package:exams_app/features/results/data/mappers/exam_result_mapper.dart';
import 'package:flutter/material.dart';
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
            size: 20,
          ),
          onPressed: () =>
              GoRouter.of(context).pushReplacementNamed(Routes.homeName),
        ),
        title: Text(
          AppStrings.examScore,
          style: TextStyles.font20Black(context),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                verticalSpace(context, 24),
                Text(
                  AppStrings.yourScore,
                  style: TextStyles.font18Black(context),
                ),
                verticalSpace(context, 32),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ScoreCircleWidget(scorePercentage: scorePercentage),
                    horizontalSpace(context, 24),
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
                  textStyle: TextStyles.font16White(context),
                  onPressed: () {
                    final appPreferences = getIt<AppPreferences>();
                    final history = appPreferences.getCachedResults();

                    if (history.isNotEmpty) {
                      final latestResultModel = history.first;

                      final latestResultEntity = latestResultModel.toEntity();

                      context.pushNamed(
                        Routes.resultDetailsName,
                        extra: latestResultEntity,
                      );
                    }
                  },
                ),
                verticalSpace(context, 16),
                SizedBox(
                  height: 50,
                  child: AppTextButton(
                    buttonText: AppStrings.startAgain,
                    textStyle: TextStyles.font16Black(context).copyWith(
                      color: ColorsManager.mainBlue,
                      fontWeight: FontWeightHelper.medium,
                    ),
                    backgroundColor: Colors.white,
                    borderColor: ColorsManager.mainBlue,
                    onPressed: () {
                      context.pushReplacementNamed(Routes.examTapName);
                    },
                  ),
                ),
                verticalSpace(context, 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
