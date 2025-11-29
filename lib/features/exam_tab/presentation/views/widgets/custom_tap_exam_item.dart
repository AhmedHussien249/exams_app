import 'package:exams_app/core/helpers/calac_date_time.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/assets.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class CustomTapExamItem extends StatelessWidget {
  const CustomTapExamItem({
    super.key,
    required this.title,
    required this.duration,
    required this.numberOfQuestions,
    this.onTap,
  });
  final String title;
  final num numberOfQuestions;
  final num duration;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: ColorsManager.textWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: SizedBox(
        height: 120,
        width: double.infinity,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                horizontalSpace(context, 12),
                SizedBox(
                  width: 42,
                  height: 47,
                  child: Image.asset(Assets.examTabImage),
                ),
                horizontalSpace(context, 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title, style: TextStyles.font16Black(context)),
                    verticalSpace(context, 4),
                    Text(
                      "$numberOfQuestions ${AppStrings.question}",
                      style: TextStyles.font12GrayDark(context).copyWith(
                        fontSize: 13,
                        color: ColorsManager.textGrayLight,
                      ),
                    ),
                    verticalSpace(context, 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        horizontalSpace(context, 16),
                        Text(
                          '${AppStrings.from} ${formatTimeOnly(getFromTime())}',
                          style: TextStyles.font14GrayLight(
                            context,
                          ).copyWith(fontSize: 13),
                        ),
                        horizontalSpace(context, 8),
                        Text(
                          '${AppStrings.to}${formatTimeOnly(getToTime(duration))}',
                          style: TextStyles.font14GrayLight(
                            context,
                          ).copyWith(fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
                horizontalSpace(context, 40),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$duration ${AppStrings.minutes}",
                      style: TextStyles.font14GrayLight(
                        context,
                      ).copyWith(fontSize: 13, color: ColorsManager.mainBlue),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
