import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTapExamItem extends StatelessWidget {
  const CustomTapExamItem({
    super.key,
    required this.title,
    required this.description,
    required this.image,
    required this.from,
    required this.to,
    required this.duration,
  });
  final String title;
  final String description;
  final String image;
  final String from;
  final String to;
  final String duration;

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
          onTap: () {
            debugPrint('Language setting tapped!');
          },

          child: Padding(
            padding: EdgeInsets.only(top: 16.h, bottom: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                horizontalSpace(24.w),
                Icon(Icons.explore, size: 40.sp, color: ColorsManager.mainBlue),
                horizontalSpace(8.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title, style: TextStyles.font16Black),
                    verticalSpace(4.h),
                    Text(
                      description,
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
                          "From:$from",
                          style: TextStyles.font14GrayLight.copyWith(
                            fontSize: 13.sp,
                          ),
                        ),
                        horizontalSpace(8.w),
                        Text(
                          "To:$to",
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
                      "$duration Minutes",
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
