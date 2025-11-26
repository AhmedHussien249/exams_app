import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/home/presentation/view/widgets/row_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeScreenItem extends StatelessWidget {
  const HomeScreenItem({
    super.key,
    required this.imagePath,
    required this.title,
  });
  final String title;
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: ColorsManager.textWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: SizedBox(
        height: 90.h,
        width: double
            .infinity,
        child: InkWell(
          onTap: () {

            GoRouter.of(context).pushNamed(Routes.examTapName);
          },

          child: RowItems(title: title, imagePath: imagePath),
        ),
      ),
    );
  }
}
