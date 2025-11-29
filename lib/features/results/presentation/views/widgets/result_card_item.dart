import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/assets.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/results/domain/entity/exam_result_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ResultCardItem extends StatelessWidget {
  final ExamResultEntity result;
  const ResultCardItem({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(Routes.resultDetailsName, extra: result);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          border: Border.all(
            color: ColorsManager.textGrayLight.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(Assets.examTabImage),
            ),
            horizontalSpace(context, 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        result.examTitle,
                        style: TextStyles.font16Black(
                          context,
                        ).copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${result.duration} ${AppStrings.minutes}',
                        style: TextStyles.font12GrayDark(
                          context,
                        ).copyWith(color: ColorsManager.mainBlue),
                      ),
                    ],
                  ),
                  verticalSpace(context, 4),
                  Text(
                    '${result.totalQuestions} ${AppStrings.question}',
                    style: TextStyles.font14GrayLight(context),
                  ),
                  verticalSpace(context, 8),
                  Text(
                    '${result.correctAnswersCount} ${AppStrings.correctedAnswers}',
                    style: TextStyles.font14GrayLight(context).copyWith(
                      color: ColorsManager.mainBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
