import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnswerResultRow extends StatelessWidget {
  final String text;
  final bool isCorrect;
  final bool isSelected;

  const AnswerResultRow({
    super.key,
    required this.text,
    required this.isCorrect,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor = ColorsManager.pintPutColor.withValues(alpha: 0.3);
    Color borderColor = Colors.transparent;
    IconData? icon;

    if (isCorrect) {
      bgColor = ColorsManager.green.withValues(alpha: 0.2);
      borderColor = ColorsManager.green;
      icon = Icons.check;
    } else if (isSelected && !isCorrect) {
      bgColor = ColorsManager.red.withValues(alpha: 0.2);
      borderColor = ColorsManager.red;
      icon = Icons.close;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: isSelected || isCorrect ? borderColor : Colors.transparent,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 24.w,
            height: 24.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCorrect
                  ? ColorsManager.green
                  : (isSelected ? ColorsManager.red : Colors.transparent),
              border: Border.all(
                color: isCorrect || isSelected
                    ? Colors.transparent
                    : ColorsManager.mainBlue,
                width: 2,
              ),
            ),
            child: Icon(icon, color: Colors.white, size: 16.sp),
          ),
          horizontalSpace(12),
          Expanded(
            child: Text(
              text,
              style: TextStyles.font14GrayLight.copyWith(
                color: ColorsManager.textBlack,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
