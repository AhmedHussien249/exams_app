// --- Helper widget for the Text Details ---
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/score_info_row.dart';
import 'package:flutter/material.dart';

class ScoreDetailsWidget extends StatelessWidget {
  const ScoreDetailsWidget({
    super.key,
    required this.correctAnswers,
    required this.incorrectAnswers,
  });

  final int correctAnswers;
  final int incorrectAnswers;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScoreInfoRow(
          title: AppStrings.correct,
          count: correctAnswers,
          color: ColorsManager.mainBlue,
        ),
        verticalSpace(16),
        ScoreInfoRow(
          title: AppStrings.incorrect,
          count: incorrectAnswers,
          color: ColorsManager.red,
        ),
      ],
    );
  }
}
