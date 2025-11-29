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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: SizedBox(
        width: double.infinity,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. الصورة (The Image)
                Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: SizedBox(
                    width: 45.w,
                    height: 45.h,
                    child: Image.asset(Assets.examTabImage),
                  ),
                ),
                horizontalSpace(context, 16),

                // 2. باقي المحتوى في عمود واحد (Content Column)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // الصف الأول: العنوان + الوقت (Duration)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyles.font16Black(context).copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            "$duration ${AppStrings.minutes}",
                            style: TextStyles.font14GrayLight(context).copyWith(
                              fontSize: 13.sp,
                              color: ColorsManager.mainBlue,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      verticalSpace(context, 4),

                      // الصف الثاني: عدد الأسئلة (Question Count)
                      Text(
                        "$numberOfQuestions ${AppStrings.question}",
                        style: TextStyles.font12GrayDark(context).copyWith(
                          fontSize: 13.sp,
                          color: ColorsManager.textGrayLight,
                        ),
                      ),

                      verticalSpace(context, 8),

                      // الصف الثالث: من ... إلى ... (From - To)
                      Row(
                        children: [
                          Text(
                            '${AppStrings.from} ${formatTimeOnly(getFromTime())}',
                            style: TextStyles.font14GrayLight(context).copyWith(
                              fontSize: 13.sp,
                              color: ColorsManager.textBlack, // لون أغمق قليلاً ليطابق التصميم
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          horizontalSpace(context, 16),
                          Text(
                            '${AppStrings.to} ${formatTimeOnly(getToTime(duration))}',
                            style: TextStyles.font14GrayLight(context).copyWith(
                              fontSize: 13.sp,
                              color: ColorsManager.textBlack,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
