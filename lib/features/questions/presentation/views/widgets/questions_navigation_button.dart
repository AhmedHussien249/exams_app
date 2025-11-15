import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionsNavigationButtons extends StatelessWidget {
  final int currentPage;
  final int totalQuestions;
  final VoidCallback onPrevPage;
  final VoidCallback onNextOrSubmit;

  const QuestionsNavigationButtons({
    super.key,
    required this.currentPage,
    required this.totalQuestions,
    required this.onPrevPage,
    required this.onNextOrSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final isFirstPage = currentPage == 0;
    final isLastPage = currentPage == totalQuestions - 1;

    return Row(
      children: [
        Expanded(
          child: Opacity(
            opacity: isFirstPage ? 0.5 : 1.0,
            child: AppTextButton(
              buttonText: AppStrings.back,
              textStyle: TextStyles.font16White.copyWith(
                color: isFirstPage
                    ? ColorsManager.textGrayDark
                    : ColorsManager.mainBlue,
              ),
              backgroundColor: isFirstPage ? Colors.grey[200] : Colors.white,
              onPressed: isFirstPage ? () {} : onPrevPage,
              borderRadius: 12.r,
              borderColor: isFirstPage ? Colors.grey : ColorsManager.mainBlue,
            ),
          ),
        ),
        horizontalSpace(16),

        Expanded(
          child: AppTextButton(
            buttonText: isLastPage ? AppStrings.finish : AppStrings.next,
            textStyle: TextStyles.font16White,
            backgroundColor: ColorsManager.mainBlue,
            onPressed: onNextOrSubmit,
            borderRadius: 12.r,
          ),
        ),
      ],
    );
  }
}
