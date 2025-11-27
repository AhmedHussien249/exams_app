import 'package:exams_app/core/helpers/calac_date_time.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/assets.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: SizedBox(
        height: 120.h,
        width: double.infinity,
        child: InkWell(
          onTap: onTap,

          child: Padding(
            padding: EdgeInsets.only(top: 12.h, bottom: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                horizontalSpace(12.w),
                SizedBox(
                  width: 42.w,
                  height: 47.h,
                  child: Image.asset(Assets.examTabImage),
                ),

                horizontalSpace(8.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title, style: TextStyles.font16Black),
                    verticalSpace(4.h),
                    Text(
                      "$numberOfQuestions ${AppStrings.question}",
                      style: TextStyles.font12GrayDark.copyWith(
                        fontSize: 13.sp,
                        color: ColorsManager.textGrayLight,
                      ),
                    ),
                    verticalSpace(16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,

                      children: [
                        horizontalSpace(16.w),

                        Text(
                          '${AppStrings.from} ${formatTimeOnly(getFromTime())}',
                          style: TextStyles.font14GrayLight.copyWith(
                            fontSize: 13.sp,
                          ),
                        ),
                        horizontalSpace(8.w),
                        Text(
                          '${AppStrings.to}${formatTimeOnly(getToTime(duration))}',
                          style: TextStyles.font14GrayLight.copyWith(
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                horizontalSpace(40.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$duration ${AppStrings.minutes}",
                      style: TextStyles.font14GrayLight.copyWith(
                        fontSize: 13.sp,
                        color: ColorsManager.mainBlue,
                      ),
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
