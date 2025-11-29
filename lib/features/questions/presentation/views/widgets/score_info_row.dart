import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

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
        Flexible(
          child: Text(
            title,
            style: TextStyles.font16Black(context).copyWith(
              color: title == AppStrings.incorrect
                  ? ColorsManager.red
                  : ColorsManager.mainBlue,
              fontWeight: FontWeightHelper.medium,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        horizontalSpace(context, 6),
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 1.5),
          ),
          child: Text(
            "$count",
            style: TextStyles.font12GrayDark(
              context,
            ).copyWith(color: color, fontWeight: FontWeightHelper.semiBold),
          ),
        ),
      ],
    );
  }
}
