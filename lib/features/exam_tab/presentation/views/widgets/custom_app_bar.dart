import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CustomAppBarr extends StatelessWidget {
  final String? title;
  final VoidCallback? onBackPressed;
  final bool showBackButton;

  const CustomAppBarr({
    super.key,
     this.title,
    this.onBackPressed,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (showBackButton)
          Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: InkWell(
              onTap: onBackPressed ?? () => GoRouter.of(context).pushReplacementNamed(Routes.homeName),
              borderRadius: BorderRadius.circular(8.r),
              child: Padding(
                padding: EdgeInsets.all(4.w),
                child: Icon(
                  Icons.arrow_back_ios,
                  color: ColorsManager.textBlack,
                  size: 22.sp,
                ),
              ),
            ),
          ),
        Text(title??"", style: TextStyles.font20Black),
      ],
    );
  }
}
