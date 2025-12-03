import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActiveItem extends StatelessWidget {
  const ActiveItem({
    super.key,
    required this.icon,
    required this.name,
    this.onTap,
  });
  final IconData icon;
  final String name;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: ColorsManager.mainBlue.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),

              child: Icon(icon, color: ColorsManager.mainBlue),
            ),
            verticalSpace(context, 4),
            Text(
              name,
              style: TextStyles.font14GrayLight(
                context,
              ).copyWith(color: ColorsManager.mainBlue, fontSize: 12.sp),
            ),
          ],
        ),
      ),
    );
  }
}
