
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TimeoutDialog extends StatelessWidget {
  final VoidCallback onViewScore;

  const TimeoutDialog({
    Key? key,
    required this.onViewScore,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          verticalSpace(16),
          Icon(Icons.hourglass_bottom,
              color: ColorsManager.mainBlue, size: 60.sp),
          verticalSpace(16),
          Text(
            "Time out !!", // (من صورة Time out.png)
            style: TextStyles.font20Black.copyWith(color: ColorsManager.red),
          ),
          verticalSpace(24),
          AppTextButton(
            buttonText: AppStrings.viewScore,
            textStyle: TextStyles.font16White,
            onPressed: onViewScore,
          ),
        ],
      ),
    );
  }
}