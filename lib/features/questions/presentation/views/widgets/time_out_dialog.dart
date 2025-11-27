import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';

class TimeoutDialog extends StatelessWidget {
  final VoidCallback onViewScore;

  const TimeoutDialog({super.key, required this.onViewScore});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          verticalSpace(context, 16),
          Icon(Icons.hourglass_bottom, color: ColorsManager.mainBlue, size: 60),
          verticalSpace(context, 16),
          Text(
            AppStrings.timeOut,
            style: TextStyles.font20Black(
              context,
            ).copyWith(color: ColorsManager.red),
          ),
          verticalSpace(context, 24),
          AppTextButton(
            buttonText: AppStrings.viewScore,
            textStyle: TextStyles.font16White(context),
            onPressed: onViewScore,
          ),
        ],
      ),
    );
  }
}
