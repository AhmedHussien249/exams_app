import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ResultCardItem extends StatelessWidget {
  const ResultCardItem({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(Routes.resultDetailsName);
      },
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          border: Border.all(
              color: ColorsManager.textGrayLight.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Container(
              width: 60.w,
              height: 60.w,
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Image.asset("assets/images/Profit.png"),
            ),
            horizontalSpace(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('High level',
                          style: TextStyles.font16Black
                              .copyWith(fontWeight: FontWeight.bold)),
                      Text('30 Minutes',
                          style: TextStyles.font12GrayDark
                              .copyWith(color: ColorsManager.mainBlue)),
                    ],
                  ),
                  verticalSpace(4),
                  Text('20 Question', style: TextStyles.font14GrayLight),
                  verticalSpace(8),
                  Text(
                    '18 corrected answers in 25 min.',
                    style: TextStyles.font14GrayLight.copyWith(
                      color: ColorsManager.mainBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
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
